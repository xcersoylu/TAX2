  METHOD save_json.

    DATA ls_wsjson TYPE ytax_t_wsjson.

    CLEAR ev_json_uuid.

    IF iv_log_uuid IS INITIAL.
      RETURN.
    ENDIF.

    "Her servis çağrısı için yeni UUID
    ev_json_uuid = cl_system_uuid=>create_uuid_x16_static( ).

    GET TIME STAMP FIELD DATA(lv_timestamp).

    ls_wsjson = VALUE #(
      client       = sy-mandt
      json_uuid    = ev_json_uuid
      log_uuid     = iv_log_uuid
      methodname   = iv_methodname
      request_json = iv_request
      response_json = iv_response
      created_at   = lv_timestamp
      created_by   = sy-uname
    ).

    INSERT ytax_t_wsjson FROM @ls_wsjson.

    IF sy-subrc <> 0.
      CLEAR ev_json_uuid.
    ENDIF.

  ENDMETHOD.