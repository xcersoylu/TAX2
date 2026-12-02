  METHOD get_log_uuid.
    CLEAR rv_log_uuid.
    SELECT SINGLE uuid FROM ytax_t_wslog WHERE companycode = @iv_companycode
                                        AND fiscalyear = @iv_fiscalyear
                                        AND fiscalperiod = @iv_fiscalperiod
                                        AND reportname = @iv_reportname
    INTO @rv_log_uuid.
  ENDMETHOD.