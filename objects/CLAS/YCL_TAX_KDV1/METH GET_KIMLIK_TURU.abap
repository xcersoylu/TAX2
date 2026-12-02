  METHOD get_kimlik_turu.
    CASE strlen( iv_taxnumber ).
      WHEN '10'.
        rv_kimlik_turu = 'VERGI_KIMLIK_NO'.
      WHEN '11'.
        rv_kimlik_turu = 'TC_KIMLIK_NO'.
    ENDCASE.
  ENDMETHOD.