  METHOD get_documents.
*    DATA lr_taxcode TYPE RANGE OF ytax_t_kdv1_calc-taxcode.
*    DATA lr_account TYPE RANGE OF ytax_t_kdv1_calc-account.
    DATA lt_dynamic_values TYPE TABLE OF i_operationalacctgdocitem.
    SELECT SINGLE withholdingfield FROM ytax_t_kdv1_calc WHERE companycode = @mv_companycode
                                                           AND withholdingfield <> ''
                                                           INTO @DATA(lv_dynamic_field).
*    SELECT DISTINCT 'I' AS sign ,
*                    'EQ' AS option,
*                    taxcode AS low
*      FROM ytax_t_kdv1_calc
*      WHERE companycode = @mv_companycode
*        AND taxcode <> ''
*      INTO CORRESPONDING FIELDS OF TABLE @lr_taxcode.
*
*    SELECT DISTINCT 'I' AS sign ,
*                    'EQ' AS option,
*                    account AS low
*      FROM ytax_t_kdv1_calc
*      WHERE companycode = @mv_companycode
*        AND account <> ''
*      INTO CORRESPONDING FIELDS OF TABLE @lr_account.

    SELECT companycode,
           accountingdocument,
           fiscalyear,
           accountingdocumenttype,
           postingdate,
           fiscalperiod,
           referencedocumenttype,
           reversalreferencedocument,
           reversalreferencedocumentcntxt,
           reversedocument,
           reversedocumentfiscalyear,
           documentreferenceid,
           documentdate
    FROM i_journalentry
    WHERE companycode EQ @mv_companycode
      AND fiscalyear  EQ @mv_fiscalyear
      AND fiscalperiod EQ @mv_fiscalperiod
      AND isreversed = @space
      AND isreversal = @space
    AND EXISTS (
      SELECT companycode
        FROM i_operationalacctgdoctaxitem
        WHERE companycode = i_journalentry~companycode
          AND accountingdocument = i_journalentry~accountingdocument
          AND fiscalyear = i_journalentry~fiscalyear
*          AND taxcode IN @lr_taxcode
*          AND glaccount IN @lr_account
    )
    INTO CORRESPONDING FIELDS OF TABLE @et_documents.
    IF sy-subrc = 0.
      SELECT bset~companycode,
             bset~accountingdocument,
             bset~fiscalyear,
             bset~taxcode,
             bset~glaccount,
             bset~conditiontype,
             bset~debitcreditcode,
             bset~transactiontypedetermination,
             bset~taxbaseamountincocodecrcy,
             bset~taxamountincocodecrcy,
             bset~companycodecurrency
      FROM @et_documents AS h INNER JOIN i_operationalacctgdoctaxitem AS bset ON bset~companycode = h~companycode
                                                                             AND bset~accountingdocument = h~accountingdocument
                                                                             AND bset~fiscalyear = h~fiscalyear
*       WHERE bset~taxcode IN @lr_taxcode
*         AND bset~glaccount IN @lr_account
       INTO CORRESPONDING FIELDS OF TABLE @et_documents_item.
      IF sy-subrc = 0.
        IF lv_dynamic_field IS NOT INITIAL.
          TRY.
              DATA(lv_allowed_field) =
                cl_abap_dyn_prg=>check_whitelist_str(
                  val       = lv_dynamic_field
                  whitelist = 'Reference1IDByBusinessPartner,Reference2IDByBusinessPartner,Reference3IDByBusinessPartner,AssignmentReference'
                ).
            CATCH cx_abap_not_in_whitelist.
              RETURN.
          ENDTRY.
          DATA(lv_where) = |docitem~{ lv_dynamic_field } IS NOT INITIAL|.
          SORT et_documents_item BY companycode accountingdocument fiscalyear taxcode glaccount.
          SELECT docitem~* FROM @et_documents_item AS item
                   INNER JOIN i_operationalacctgdocitem AS docitem ON docitem~companycode = item~companycode
                                                                 AND docitem~accountingdocument = item~accountingdocument
                                                                 AND docitem~fiscalyear = item~fiscalyear
                                                                 AND docitem~taxcode = item~taxcode
                                                                 AND docitem~glaccount = item~glaccount
           WHERE (lv_where)
          INTO CORRESPONDING FIELDS OF TABLE @lt_dynamic_values.
          LOOP AT lt_dynamic_values INTO DATA(ls_dynamic_values).
            READ TABLE et_documents_item ASSIGNING FIELD-SYMBOL(<ls_documents_item>) WITH KEY companycode = ls_dynamic_values-companycode
                                                                                              accountingdocument = ls_dynamic_values-accountingdocument
                                                                                              fiscalyear = ls_dynamic_values-fiscalyear
                                                                                              taxcode = ls_dynamic_values-taxcode
                                                                                              glaccount = ls_dynamic_values-glaccount BINARY SEARCH.
            IF sy-subrc = 0.
              ASSIGN COMPONENT lv_dynamic_field OF STRUCTURE ls_dynamic_values TO FIELD-SYMBOL(<lv_value>).
              <ls_documents_item>-dynamicvalue = <lv_value>.
            ENDIF.
          ENDLOOP.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDMETHOD.