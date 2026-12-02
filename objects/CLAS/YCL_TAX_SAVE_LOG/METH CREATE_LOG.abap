  METHOD create_log.

    DATA ls_wslog TYPE ytax_t_wslog.

    CLEAR ev_log_uuid.

    "Yeni UUID üret
    ev_log_uuid = cl_system_uuid=>create_uuid_x16_static( ).

    "Timestamp
    GET TIME STAMP FIELD DATA(lv_timestamp).

    ls_wslog = VALUE #(
      client       = sy-mandt
      uuid         = ev_log_uuid
      reportname   = iv_reportname
      companycode  = iv_companycode
      fiscalyear   = iv_fiscalyear
      fiscalperiod = iv_fiscalperiod
      status       = 'BASLANGIC'
      created_at   = lv_timestamp
      created_by   = sy-uname
      changed_at   = lv_timestamp
      changed_by   = sy-uname
    ).

    INSERT ytax_t_wslog FROM @ls_wslog.

    IF sy-subrc <> 0.
      CLEAR ev_log_uuid.
    ENDIF.

  ENDMETHOD.