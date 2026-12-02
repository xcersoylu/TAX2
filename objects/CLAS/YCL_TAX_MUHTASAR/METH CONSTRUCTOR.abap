  METHOD constructor.
    mv_companycode = iv_companycode.
    mv_fiscalperiod = iv_fiscalperiod.
    mv_fiscalyear = iv_fiscalyear.
    SELECT SINGLE * FROM ytax_t_com_param WHERE companycode = @mv_companycode INTO @ms_company_parameters.
    SELECT * FROM ytax_t_rep_param WHERE companycode = @mv_companycode AND reportname = 'MUHTASAR' INTO TABLE @mt_report_parameters.
  ENDMETHOD.