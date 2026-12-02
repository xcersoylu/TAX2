  METHOD factory.
    SELECT SINGLE classname FROM ytax_t_com_param WHERE companycode = @iv_companycode INTO @DATA(lv_classname).
    IF sy-subrc = 0.
      IF lv_classname IS INITIAL.
        CREATE OBJECT ro_object TYPE ycl_tax_muhtasar
          EXPORTING
            iv_companycode  = iv_companycode
            iv_fiscalyear   = iv_fiscalyear
            iv_fiscalperiod = iv_fiscalperiod.
      ELSE.
        CREATE OBJECT ro_object TYPE (lv_classname) EXPORTING iv_companycode = iv_companycode
                                                              iv_fiscalyear = iv_fiscalyear
                                                              iv_fiscalperiod = iv_fiscalperiod.
      ENDIF.
    ELSE.
      CREATE OBJECT ro_object TYPE ycl_tax_muhtasar
        EXPORTING
          iv_companycode  = iv_companycode
          iv_fiscalyear   = iv_fiscalyear
          iv_fiscalperiod = iv_fiscalperiod.
    ENDIF.
  ENDMETHOD.