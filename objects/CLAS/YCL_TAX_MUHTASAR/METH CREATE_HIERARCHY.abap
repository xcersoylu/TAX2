  METHOD create_hierarchy.
    DATA(lt_documents) = it_documents.
    DATA lv_tabix TYPE sy-tabix.
    DATA lv_tabix2 TYPE sy-tabix.
    DATA lv_tabix3 TYPE sy-tabix.
    DATA ls_tree TYPE ytax_s_muh_report.
    SELECT lvl1~level1 , tx~level1_tx FROM ytax_t_muh_lvl1 AS lvl1
                                      LEFT OUTER JOIN ytax_t_level1 AS tx ON tx~level1 = lvl1~level1
                                                                         and tx~reportname = 'MUHTASAR'
             WHERE companycode = @mv_companycode
             INTO TABLE @DATA(lt_level1).
    SELECT lvl2~level1 , lvl2~level2 , tx~level2_tx FROM ytax_t_muh_lvl2 AS lvl2
                                                    LEFT OUTER JOIN ytax_t_level2 AS tx ON tx~level2 = lvl2~level2
                                                                                       and tx~reportname = 'MUHTASAR'
             WHERE companycode = @mv_companycode
             INTO TABLE @DATA(lt_level2).
    SELECT calc~companycode,calc~level1,calc~level2,calc~transactiontype,calc~withholdingtaxtype,calc~withholdingtaxcode
    FROM ytax_t_muh_calc AS calc LEFT OUTER JOIN ytax_t_trantype AS ttype ON ttype~level1 = calc~level1
                                                                          AND ttype~level2 = calc~level2
                                                                          AND ttype~transactiontype = calc~transactiontype
                                                                          AND ttype~reportname = 'MUHTASAR'
             WHERE calc~companycode = @mv_companycode
             INTO TABLE @DATA(lt_calc).
    SORT lt_level1 BY level1.
    SORT lt_level2 BY level1 level2.
    SORT lt_calc BY level1 level2 .
    SORT lt_documents BY companycode accountingdocument fiscalyear.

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

        LOOP AT lt_calc INTO DATA(ls_calc) FROM lv_tabix2.
          IF ls_calc-level1 <> ls_level2-level1 OR
             ls_calc-level2 <> ls_level2-level2.
            EXIT.
          ENDIF.
          LOOP AT lt_documents INTO DATA(ls_document).
            IF ls_calc-withholdingtaxtype IS NOT INITIAL AND ls_calc-withholdingtaxtype <> ls_document-withholdingtaxtype.
              CONTINUE.
            ENDIF.
            IF ls_calc-withholdingtaxcode IS NOT INITIAL AND ls_calc-withholdingtaxcode <> ls_document-withholdingtaxcode.
              CONTINUE.
            ENDIF.

            CLEAR ls_tree.
            "level1
            ls_tree-companycode                 = ls_document-companycode.
            ls_tree-level1                      = ls_calc-level1.
            ls_tree-level1_tx                   = ls_level1-level1_tx.
            ls_tree-whldgtaxamtincocodecrcy     = ls_document-whldgtaxamtincocodecrcy.
            ls_tree-whldgtaxbaseamtincocodecrcy = ls_document-whldgtaxbaseamtincocodecrcy.
            COLLECT ls_tree INTO et_report_tree.
            "level2
            ls_tree-level2      = ls_calc-level2.
            ls_tree-level2_tx   = ls_level2-level2_tx.
            COLLECT ls_tree INTO et_report_tree.
            "level3
            ls_tree-level3 = COND #( WHEN ls_calc-transactiontype IS NOT INITIAL THEN ls_calc-transactiontype
                                     ELSE 'Detay' ).
            ls_tree-level3_tx = 'Detay'.
            COLLECT ls_tree INTO et_report_tree.
            APPEND VALUE #( companycode                 = ls_document-companycode
                            level1                      = ls_tree-level1
                            level1_tx                   = ls_tree-level1_tx
                            level2                      = ls_tree-level2
                            level2_tx                   = ls_tree-level2_tx
                            level3                      = ls_tree-level3
                            level3_tx                   = ls_tree-level3_tx
                            accountingdocument          = ls_document-accountingdocument
                            fiscalyear                  = ls_document-fiscalyear
                            accountingdocumentitem      = ls_document-accountingdocumentitem
                            withholdingtaxtype          = ls_document-withholdingtaxtype
                            withholdingtaxcode          = ls_Document-withholdingtaxcode
                            whldgtaxbaseamtincocodecrcy = ls_Document-whldgtaxbaseamtincocodecrcy
                            whldgtaxamtincocodecrcy     = ls_document-whldgtaxamtincocodecrcy
                            companycodecurrency         = ls_document-companycodecurrency
                            documentdate                = ls_document-documentdate
                            postingdate                 = ls_document-postingdate  ) to et_report_detail.

          ENDLOOP.
        ENDLOOP.
      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.