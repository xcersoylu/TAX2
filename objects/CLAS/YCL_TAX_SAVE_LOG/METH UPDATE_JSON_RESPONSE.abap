  METHOD update_json_response.
    IF iv_json_uuid IS INITIAL.
      RETURN.
    ENDIF.

    UPDATE ytax_t_wsjson
      SET response_json = @iv_response
      WHERE json_uuid = @iv_json_uuid.
  ENDMETHOD.