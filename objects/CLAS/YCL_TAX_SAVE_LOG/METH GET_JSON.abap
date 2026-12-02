  METHOD get_json.

    CLEAR et_wsjson.

    IF iv_log_uuid IS INITIAL.
      RETURN.
    ENDIF.


    SELECT *
      FROM ytax_t_wsjson
      WHERE log_uuid = @iv_log_uuid
      ORDER BY created_at
      INTO TABLE @et_wsjson.

  ENDMETHOD.