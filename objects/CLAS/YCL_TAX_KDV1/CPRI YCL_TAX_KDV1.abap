  PRIVATE SECTION.
    METHODS get_month IMPORTING iv_fiscalperiod TYPE monat RETURNING VALUE(rv_monthname) TYPE val_text.
    METHODS get_kimlik_turu IMPORTING iv_taxnumber TYPE string RETURNING VALUE(rv_kimlik_turu) TYPE string.
    METHODS get_period_end_date RETURNING VALUE(rv_date) TYPE d.
