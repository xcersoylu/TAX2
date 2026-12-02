  PRIVATE SECTION.
    METHODS get_month IMPORTING iv_fiscalperiod TYPE monat RETURNING VALUE(rv_monthname) TYPE val_text.
    METHODS get_period_end_date RETURNING VALUE(rv_date) TYPE d.