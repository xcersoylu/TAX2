  METHOD create_hierarchy.
    TYPES:
      BEGIN OF ty_tax_rate,
        taxcode  TYPE mwskz,
        taxratio TYPE ytax_e_taxratio,
      END OF ty_tax_rate.
    DATA lt_tax_rate TYPE HASHED TABLE OF ty_tax_rate WITH UNIQUE KEY taxcode.
    DATA ls_tree TYPE ytax_s_kdv1_report.
    DATA lt_documents      TYPE ytax_tt_kdv1_document.
    DATA lt_documents_item TYPE ytax_tt_kdv1_document_item.
    DATA lv_tabix TYPE sy-tabix.
    DATA lv_tabix2 TYPE sy-tabix.
    DATA lv_tabix3 TYPE sy-tabix.
    DATA lr_taxcode TYPE RANGE OF mwskz.
    lt_documents = it_documents.
    lt_documents_item = it_documents_item.
    SELECT lvl1~level1 , tx~level1_tx FROM ytax_t_kdv1_lvl1 AS lvl1
                                      LEFT OUTER JOIN ytax_t_level1 AS tx ON tx~level1 = lvl1~level1
                                                                         AND tx~reportname = 'KDV1'
             WHERE companycode = @mv_companycode
             INTO TABLE @DATA(lt_level1).
    SELECT lvl2~level1 , lvl2~level2 , tx~level2_tx FROM ytax_t_kdv1_lvl2 AS lvl2
                                                    LEFT OUTER JOIN ytax_t_level2 AS tx ON tx~level2 = lvl2~level2
                                                                                       AND tx~reportname = 'KDV1'
             WHERE companycode = @mv_companycode
             INTO TABLE @DATA(lt_level2).
    SELECT calc~companycode,calc~level1,calc~level2,calc~transactiontype,calc~paymenttype,calc~taxcode,calc~account,calc~documenttype,
           calc~conditiontype,calc~debitcreditcode,calc~withholdingfield ,ttype~transactiontype_tx , wh_ratio~taxratio,wh_ratio~withholdingtaxratio,
           calc~notificationtype,calc~collect
    FROM ytax_t_kdv1_calc AS calc LEFT OUTER JOIN ytax_t_trantype AS ttype ON ttype~level1 = calc~level1
                                                                          AND ttype~level2 = calc~level2
                                                                          AND ttype~transactiontype = calc~transactiontype
                                                                          AND ttype~reportname = 'KDV1'
                                  LEFT OUTER JOIN ytax_t_wh_ratio AS wh_ratio ON wh_ratio~companycode = calc~companycode
                                                                             AND wh_ratio~withholdingtaxcode = calc~taxcode
             WHERE calc~companycode = @mv_companycode
             INTO TABLE @DATA(lt_calc).

    LOOP AT lt_calc INTO DATA(ls_calc) WHERE taxratio IS INITIAL.
      APPEND VALUE #( sign   = 'I'
                      option = 'EQ'
                      low    = ls_calc-taxcode ) TO lr_taxcode.
    ENDLOOP.
    SORT lr_taxcode BY low.
    DELETE ADJACENT DUPLICATES FROM lr_taxcode COMPARING low.
    DATA(lv_date) = get_period_end_date(  ).
    SELECT country,
           taxcalculationprocedure,
           taxcode,
           cndnrecordvaliditystartdate,
           vatconditiontype,
           cndnrecordvalidityenddate,
           conditionrateratio
      FROM i_taxcoderate
      WHERE country = 'TR'
        AND taxcode IN @lr_taxcode
                AND cndnrecordvalidityenddate >= @lv_date
                AND cndnrecordvaliditystartdate <= @lv_date
      INTO TABLE @DATA(lt_tax_rate_std).

    SORT lt_tax_rate_std BY taxcode.
    DELETE ADJACENT DUPLICATES FROM lt_tax_rate_std COMPARING taxcode.

    lt_tax_rate = VALUE #(
      FOR ls_rate IN lt_tax_rate_std
      (
        taxcode       = ls_rate-taxcode
        taxratio      = ls_rate-conditionrateratio
      )
    ).

    LOOP AT lt_calc ASSIGNING FIELD-SYMBOL(<ls_calc>) WHERE taxratio IS INITIAL.
      READ TABLE lt_tax_rate WITH TABLE KEY taxcode = <ls_calc>-taxcode INTO DATA(ls_tax_rate).
      IF sy-subrc = 0.
        CONDENSE ls_tax_rate-taxratio.
        <ls_calc>-taxratio = ls_tax_rate-taxratio.
      ENDIF.
    ENDLOOP.

    SORT lt_level1 BY level1.
    SORT lt_level2 BY level1 level2.
    SORT lt_calc BY level1 level2 .
    SORT lt_documents BY companycode accountingdocument fiscalyear.
    SORT lt_documents_item BY companycode accountingdocument fiscalyear.
    LOOP AT lt_level1 INTO DATA(ls_level1).
      READ TABLE lt_level2 TRANSPORTING NO FIELDS WITH KEY level1 = ls_level1-level1 BINARY SEARCH.
      IF sy-subrc = 0.
        lv_tabix = sy-tabix.
      ELSE.
        CONTINUE.
      ENDIF.
      LOOP AT lt_level2 INTO DATA(ls_level2) FROM lv_tabix.
        IF ls_level2-level1 <> ls_level1-level1.
          EXIT.
        ENDIF.

        READ TABLE lt_calc TRANSPORTING NO FIELDS WITH KEY level1 = ls_level2-level1
                                                           level2 = ls_level2-level2 BINARY SEARCH.
        IF sy-subrc = 0.
          lv_tabix2 = sy-tabix.
        ELSE.
          CONTINUE.
        ENDIF.

        LOOP AT lt_calc INTO ls_calc FROM lv_tabix2.
          IF ls_calc-level1 <> ls_level2-level1 OR
             ls_calc-level2 <> ls_level2-level2.
            EXIT.
          ENDIF.
          IF ls_calc-documenttype IS INITIAL.
            LOOP AT lt_documents INTO DATA(ls_document).
              READ TABLE lt_documents_item TRANSPORTING NO FIELDS WITH KEY companycode = ls_document-companycode
                                                                           accountingdocument = ls_document-accountingdocument
                                                                           fiscalyear = ls_document-fiscalyear BINARY SEARCH.
              IF sy-subrc = 0.
                lv_tabix3 = sy-tabix.
              ELSE.
                CONTINUE.
              ENDIF.
              LOOP AT lt_documents_item INTO DATA(ls_document_item) FROM lv_tabix3.
                IF ls_document_item-companycode <> ls_document-companycode OR
                   ls_document_item-accountingdocument <> ls_document-accountingdocument OR
                   ls_document_item-fiscalyear <> ls_document-fiscalyear.
                  EXIT.
                ENDIF.
                IF ls_calc-taxcode IS NOT INITIAL AND ls_calc-taxcode <> ls_document_item-taxcode.
                  CONTINUE.
                ENDIF.
                IF ls_calc-account IS NOT INITIAL AND ls_calc-account <> ls_document_item-glaccount.
                  CONTINUE.
                ENDIF.
                IF ls_calc-conditiontype IS NOT INITIAL AND ls_calc-conditiontype <> ls_document_item-conditiontype.
                  CONTINUE.
                ENDIF.
                IF ls_calc-debitcreditcode IS NOT INITIAL AND ls_calc-debitcreditcode <> ls_document_item-debitcreditcode.
                  CONTINUE.
                ENDIF.
                IF ls_calc-withholdingfield IS NOT INITIAL AND ls_calc-transactiontype+5(*) <> ls_document_item-dynamicvalue.
                  CONTINUE.
                ENDIF.
                CLEAR ls_tree.
                IF ls_calc-transactiontype = 'KDV1_109'.
                  ls_document_item-taxbaseamountincocodecrcy = abs( ls_document_item-taxbaseamountincocodecrcy ).
                  ls_document_item-taxamountincocodecrcy = abs( ls_document_item-taxamountincocodecrcy ).
                ENDIF.
                IF ls_calc-level2 = '0101'. "kısmi tevkifatta matrahlar hep eksi geliyordu buda toplamı etkiliyordu o yüzden abs alınıyor.
                  ls_document_item-taxbaseamountincocodecrcy = abs( ls_document_item-taxbaseamountincocodecrcy ).
                ENDIF.
                "level1
                ls_tree-companycode                 = ls_document_item-companycode.
                ls_tree-level1                      = ls_calc-level1.
                ls_tree-level1_tx                   = ls_level1-level1_tx.
                ls_tree-companycodecurrency         = ls_document_item-companycodecurrency.
                IF ls_calc-level2 <> '0203'. "indirilecek KDV bu seviye 1 toplamına dahil edilmeeyecek.
                  ls_tree-taxbaseamountincocodecrcy   = ls_document_item-taxbaseamountincocodecrcy.
                  ls_tree-taxamountincocodecrcy       = ls_document_item-taxamountincocodecrcy.
*                ls_tree-withholdingamount           = ls_document_item-taxamountincocodecrcy  * ls_calc-withholdingtaxratio.
                  IF ls_calc-withholdingtaxratio IS NOT INITIAL.
                    ls_tree-withholdingamount           = ls_document_item-taxamountincocodecrcy.
                  ENDIF.
                ENDIF.
                COLLECT ls_tree INTO et_report_tree.

                "level2
                ls_tree-level2      = ls_calc-level2.
                ls_tree-level2_tx   = ls_level2-level2_tx.
                IF ls_calc-level2 = '0203'.
                  ls_tree-taxbaseamountincocodecrcy   = ls_document_item-taxbaseamountincocodecrcy.
                  ls_tree-taxamountincocodecrcy       = ls_document_item-taxamountincocodecrcy.
*                ls_tree-withholdingamount           = ls_document_item-taxamountincocodecrcy  * ls_calc-withholdingtaxratio.
                  IF ls_calc-withholdingtaxratio IS NOT INITIAL.
                    ls_tree-withholdingamount           = ls_document_item-taxamountincocodecrcy.
                  ENDIF.
                ENDIF.
                COLLECT ls_tree INTO et_report_tree.

                "level3
                ls_tree-level3 = COND #( WHEN ls_calc-transactiontype IS NOT INITIAL THEN ls_calc-transactiontype
                                         WHEN ls_calc-paymenttype IS NOT INITIAL THEN ls_calc-paymenttype
                                         WHEN ls_calc-taxcode IS NOT INITIAL THEN ls_calc-taxcode
                                         ELSE 'Detay' ).
                ls_tree-level3_tx = COND #(  WHEN ls_calc-transactiontype_tx IS INITIAL THEN 'Detay' ELSE ls_calc-transactiontype_tx ).
                IF ls_calc-collect IS INITIAL.
                  ls_tree-taxratio                    = ls_calc-taxratio.
                  ls_tree-notificationtype            = ls_calc-notificationtype.
                  ls_tree-withholdingratio            = ls_calc-withholdingtaxratio.
                ENDIF.
                COLLECT ls_tree INTO et_report_tree.
                APPEND VALUE #( companycode                  = ls_tree-companycode
                                level1                       = ls_tree-level1
                                level1_tx                    = ls_tree-level1_tx
                                level2                       = ls_tree-level2
                                level2_tx                    = ls_tree-level2_tx
                                level3                       = ls_tree-level3
                                level3_tx                    = ls_tree-level3_tx
                                accountingdocument           = ls_document_item-accountingdocument
                                fiscalyear                   = ls_document_item-fiscalyear
                                taxcode                      = ls_document_item-taxcode
                                glaccount                    = ls_document_item-glaccount
                                documenttype                 = ls_document_item-documenttype
                                conditiontype                = ls_document_item-conditiontype
                                debitcreditcode              = ls_document_item-debitcreditcode
                                transactiontypedetermination = ls_document_item-transactiontypedetermination
                                taxbaseamountincocodecrcy    = ls_document_item-taxbaseamountincocodecrcy
                                taxamountincocodecrcy        = ls_document_item-taxamountincocodecrcy
                                withholdingamount            = ls_document_item-taxamountincocodecrcy * ls_calc-withholdingtaxratio
                                withholdingratio             = ls_calc-withholdingtaxratio
                                companycodecurrency          = ls_document_item-companycodecurrency
                                taxcoderatio                 = ls_calc-taxratio
                                notificationtype             = ls_calc-notificationtype
                                postingdate                  = ls_document-postingdate
                                documentdate                 = ls_document-documentdate ) TO et_report_detail.
              ENDLOOP.
            ENDLOOP.
          ELSE.
            LOOP AT lt_documents INTO ls_document WHERE accountingdocumenttype = ls_calc-documenttype.
              READ TABLE lt_documents_item TRANSPORTING NO FIELDS WITH KEY companycode = ls_document-companycode
                                                                           accountingdocument = ls_document-accountingdocument
                                                                           fiscalyear = ls_document-fiscalyear BINARY SEARCH.
              IF sy-subrc = 0.
                lv_tabix3 = sy-tabix.
              ELSE.
                CONTINUE.
              ENDIF.
              LOOP AT lt_documents_item INTO ls_document_item FROM lv_tabix3.
                IF ls_document_item-companycode <> ls_document-companycode OR
                   ls_document_item-accountingdocument <> ls_document-accountingdocument OR
                   ls_document_item-fiscalyear <> ls_document-fiscalyear.
                  EXIT.
                ENDIF.
                IF ls_calc-taxcode IS NOT INITIAL AND ls_calc-taxcode <> ls_document_item-taxcode.
                  CONTINUE.
                ENDIF.
                IF ls_calc-account IS NOT INITIAL AND ls_calc-account <> ls_document_item-glaccount.
                  CONTINUE.
                ENDIF.
                IF ls_calc-conditiontype IS NOT INITIAL AND ls_calc-conditiontype <> ls_document_item-conditiontype.
                  CONTINUE.
                ENDIF.
                IF ls_calc-debitcreditcode IS NOT INITIAL AND ls_calc-debitcreditcode <> ls_document_item-debitcreditcode.
                  CONTINUE.
                ENDIF.
                IF ls_calc-withholdingfield IS NOT INITIAL AND ls_calc-transactiontype+5(*) <> ls_document_item-dynamicvalue.
                  CONTINUE.
                ENDIF.
                CLEAR ls_tree.
                IF ls_calc-transactiontype = 'KDV1_109'.
                  ls_document_item-taxbaseamountincocodecrcy = abs( ls_document_item-taxbaseamountincocodecrcy ).
                  ls_document_item-taxamountincocodecrcy = abs( ls_document_item-taxamountincocodecrcy ).
                ENDIF.
                IF ls_calc-level2 = '0101'. "kısmi tevkifatta matrahlar hep eksi geliyordu buda toplamı etkiliyordu o yüzden abs alınıyor.
                  ls_document_item-taxbaseamountincocodecrcy = abs( ls_document_item-taxbaseamountincocodecrcy ).
                ENDIF.
                "level1
                ls_tree-companycode                 = ls_document_item-companycode.
                ls_tree-level1                      = ls_calc-level1.
                ls_tree-level1_tx                   = ls_level1-level1_tx.
                ls_tree-companycodecurrency         = ls_document_item-companycodecurrency.
                IF ls_calc-level2 <> '0203'. "indirilecek KDV bu seviye 1 toplamına dahil edilmeeyecek.
                  ls_tree-taxbaseamountincocodecrcy   = ls_document_item-taxbaseamountincocodecrcy.
                  ls_tree-taxamountincocodecrcy       = ls_document_item-taxamountincocodecrcy.
*                ls_tree-withholdingamount           = ls_document_item-taxamountincocodecrcy  * ls_calc-withholdingtaxratio.
                  IF ls_calc-withholdingtaxratio IS NOT INITIAL.
                    ls_tree-withholdingamount           = ls_document_item-taxamountincocodecrcy.
                  ENDIF.
                ENDIF.
                COLLECT ls_tree INTO et_report_tree.

                "level2
                ls_tree-level2      = ls_calc-level2.
                ls_tree-level2_tx   = ls_level2-level2_tx.
                IF ls_calc-level2 = '0203'.
                  ls_tree-taxbaseamountincocodecrcy   = ls_document_item-taxbaseamountincocodecrcy.
                  ls_tree-taxamountincocodecrcy       = ls_document_item-taxamountincocodecrcy.
*                ls_tree-withholdingamount           = ls_document_item-taxamountincocodecrcy  * ls_calc-withholdingtaxratio.
                  IF ls_calc-withholdingtaxratio IS NOT INITIAL.
                    ls_tree-withholdingamount           = ls_document_item-taxamountincocodecrcy.
                  ENDIF.
                ENDIF.
                COLLECT ls_tree INTO et_report_tree.

                "level3
                ls_tree-level3 = COND #( WHEN ls_calc-transactiontype IS NOT INITIAL THEN ls_calc-transactiontype
                                         WHEN ls_calc-paymenttype IS NOT INITIAL THEN ls_calc-paymenttype
                                         WHEN ls_calc-taxcode IS NOT INITIAL THEN ls_calc-taxcode
                                         ELSE 'Detay' ).
                ls_tree-level3_tx = COND #(  WHEN ls_calc-transactiontype_tx IS INITIAL THEN 'Detay' ELSE ls_calc-transactiontype_tx ).
                IF ls_calc-collect IS INITIAL.
                  ls_tree-taxratio                    = ls_calc-taxratio.
                  ls_tree-notificationtype            = ls_calc-notificationtype.
                  ls_tree-withholdingratio            = ls_calc-withholdingtaxratio.
                ENDIF.
                COLLECT ls_tree INTO et_report_tree.

                APPEND VALUE #( companycode                  = ls_tree-companycode
                                level1                       = ls_tree-level1
                                level1_tx                    = ls_tree-level1_tx
                                level2                       = ls_tree-level2
                                level2_tx                    = ls_tree-level2_tx
                                level3                       = ls_tree-level3
                                level3_tx                    = ls_tree-level3_tx
                                accountingdocument           = ls_document_item-accountingdocument
                                fiscalyear                   = ls_document_item-fiscalyear
                                taxcode                      = ls_document_item-taxcode
                                glaccount                    = ls_document_item-glaccount
                                documenttype                 = ls_document_item-documenttype
                                conditiontype                = ls_document_item-conditiontype
                                debitcreditcode              = ls_document_item-debitcreditcode
                                transactiontypedetermination = ls_document_item-transactiontypedetermination
                                taxbaseamountincocodecrcy    = ls_document_item-taxbaseamountincocodecrcy
                                taxamountincocodecrcy        = ls_document_item-taxamountincocodecrcy
                                withholdingamount            = ls_document_item-taxamountincocodecrcy * ls_calc-withholdingtaxratio
                                withholdingratio             = ls_calc-withholdingtaxratio
                                companycodecurrency          = ls_document_item-companycodecurrency
                                taxcoderatio                 = ls_calc-taxratio
                                notificationtype             = ls_calc-notificationtype
                                postingdate                  = ls_document-postingdate
                                documentdate                 = ls_document-documentdate ) TO et_report_detail.

              ENDLOOP.
            ENDLOOP.
          ENDIF.
        ENDLOOP.
      ENDLOOP.
    ENDLOOP.
    LOOP AT et_report_tree ASSIGNING FIELD-SYMBOL(<ls_tree>) WHERE taxbaseamountincocodecrcy < 0 OR
                                                                   taxamountincocodecrcy < 0 OR
                                                                   withholdingamount < 0.
      <ls_tree>-taxbaseamountincocodecrcy = abs( <ls_tree>-taxbaseamountincocodecrcy ).
      <ls_tree>-taxamountincocodecrcy = abs( <ls_tree>-taxamountincocodecrcy ).
      <ls_tree>-withholdingamount = abs( <ls_tree>-withholdingamount ).
    ENDLOOP.
*tevkifat uygulanmayanlardan Özel matrahı ineceğiz  0501 den 0502 çıkarılacak.
    LOOP AT et_report_tree ASSIGNING <ls_tree> WHERE level1 = '05'
                                                 AND level2 = '0501'.
      IF <ls_tree>-level3 IS INITIAL.
        READ TABLE et_report_tree INTO DATA(ls_0502_level2) WITH KEY level1 = '05'
                                                                     level2 = '0502'
                                                                     level3 = ''.
        IF sy-subrc = 0. "level2 düzeyi
          <ls_tree>-taxbaseamountincocodecrcy -= ls_0502_level2-taxbaseamountincocodecrcy.
          <ls_tree>-taxamountincocodecrcy -= ls_0502_level2-taxamountincocodecrcy.
          <ls_tree>-withholdingamount -= ls_0502_level2-withholdingamount.
        ENDIF.
      ELSE. "level3 düzeyinde de aynı oranlı olanlar aynı oranlı olanlardan çıkarılıyor.
        LOOP AT et_report_tree INTO DATA(ls_0502_level3) WHERE level1 = '05'
                                                           AND level2 = '0502'
                                                           AND level3 IS NOT INITIAL.
          IF ls_0502_level3-taxratio = <ls_tree>-taxratio.
            <ls_tree>-taxbaseamountincocodecrcy -= ls_0502_level3-taxbaseamountincocodecrcy.
            <ls_tree>-taxamountincocodecrcy -= ls_0502_level3-taxamountincocodecrcy.
            <ls_tree>-withholdingamount -= ls_0502_level3-withholdingamount.
          ENDIF.
        ENDLOOP.
      ENDIF.
    ENDLOOP.
    READ TABLE et_report_tree ASSIGNING <ls_tree> WHERE level1 = '05'
                                                    AND level2 = ''
                                                    AND level3 = ''.
    IF sy-subrc = 0.
      <ls_tree>-taxbaseamountincocodecrcy -= ls_0502_level2-taxbaseamountincocodecrcy.
      <ls_tree>-taxamountincocodecrcy     -= ls_0502_level2-taxamountincocodecrcy.
      <ls_tree>-withholdingamount         -= ls_0502_level2-withholdingamount.
    ENDIF.
  ENDMETHOD.