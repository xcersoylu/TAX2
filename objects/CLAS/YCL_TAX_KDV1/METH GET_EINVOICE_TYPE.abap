  METHOD get_einvoice_type.
    SELECT invoicetype~companycode,
           invoicetype~accountingdocument,
           invoicetype~fiscalyear,
           invoicetype~documentreferenceid,
           CASE WHEN einvoice~profileid = 'EARSIV' THEN 'KDV1_2'
                ELSE 'KDV1_1' END AS einvoice_type
       FROM @ct_invoicetype AS invoicetype INNER JOIN zetr_ddl_i_outgoing_invoices AS einvoice ON einvoice~companycode = invoicetype~companycode
                                                                                              AND einvoice~invoiceid = invoicetype~documentreferenceid
       ORDER BY invoicetype~companycode,
                invoicetype~accountingdocument,
                invoicetype~fiscalyear
       INTO TABLE @DATA(lt_data).

    ct_invoicetype = CORRESPONDING #( lt_data ).

  ENDMETHOD.