  METHOD get_period_end_date.
    rv_date = |{ mv_fiscalyear }{ mv_fiscalperiod }01|.

    rv_date = rv_date + 32.
    rv_date+6(2) = '01'.
    rv_date = rv_date - 1.
  ENDMETHOD.