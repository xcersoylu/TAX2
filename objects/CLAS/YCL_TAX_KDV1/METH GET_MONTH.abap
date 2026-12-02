  METHOD get_month.
    rv_monthname = SWITCH string( iv_fiscalperiod
    WHEN '01' THEN 'OCAK'
    WHEN '02' THEN 'SUBAT'
    WHEN '03' THEN 'MART'
    WHEN '04' THEN 'NISAN'
    WHEN '05' THEN 'MAYIS'
    WHEN '06' THEN 'HAZIRAN'
    WHEN '07' THEN 'TEMMUZ'
    WHEN '08' THEN 'AGUSTOS'
    WHEN '09' THEN 'EYLUL'
    WHEN '10' THEN 'EKIM'
    WHEN '11' THEN 'KASIM'
    WHEN '12' THEN 'ARALIK'
    ELSE ''
  ).
  ENDMETHOD.