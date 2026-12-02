  METHOD get_documents.
    SELECT je~companycode,
           je~accountingdocument,
           je~fiscalyear,
           wh~accountingdocumentitem,
           je~accountingdocumenttype,
           je~postingdate,
           je~fiscalperiod,
           je~documentdate,
           wh~withholdingtaxtype,
           wh~withholdingtaxcode,
           wh~whldgtaxbaseamtincocodecrcy,
           wh~whldgtaxamtincocodecrcy,
           wh~companycodecurrency
    FROM i_journalentry AS je INNER JOIN i_withholdingtaxitem AS wh ON wh~companycode = je~companycode
                                                                   AND wh~accountingdocument = je~accountingdocument
                                                                   AND wh~fiscalyear = je~fiscalyear
    WHERE je~companycode EQ @mv_companycode
      AND je~fiscalyear  EQ @mv_fiscalyear
      AND je~fiscalperiod EQ @mv_fiscalperiod
      AND je~isreversed = @space
      AND je~isreversal = @space
    INTO CORRESPONDING FIELDS OF TABLE @et_documents.
  ENDMETHOD.