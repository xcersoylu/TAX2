  METHOD find_json_member.

    DATA:
      lv_position    TYPE i,
      lv_key_end     TYPE i,
      lv_key_length  TYPE i,
      lv_value_start TYPE i,
      lv_value_end   TYPE i,
      lv_key         TYPE string,
      lv_length      TYPE i,
      lv_char        TYPE c LENGTH 1.

    CLEAR:
      ev_key_start,
      ev_value_start,
      ev_value_end.

    ev_comma_before = -1.
    ev_comma_after  = -1.

    rv_found = abap_false.

    lv_length = strlen( iv_json ).

    lv_position = skip_json_whitespace(
      iv_json     = iv_json
      iv_position = iv_object_start
    ).

    IF lv_position >= lv_length
       OR iv_json+lv_position(1) <> '{'.
      RETURN.
    ENDIF.

    lv_position = lv_position + 1.

    WHILE lv_position < lv_length.

      lv_position = skip_json_whitespace(
        iv_json     = iv_json
        iv_position = lv_position
      ).

      IF lv_position >= lv_length.
        RETURN.
      ENDIF.

      lv_char = iv_json+lv_position(1).

      IF lv_char = '}'.
        RETURN.
      ENDIF.

      ev_key_start = lv_position.

      lv_key_end = get_json_value_end(
        iv_json  = iv_json
        iv_start = lv_position
      ).

      IF lv_key_end <= lv_position.
        RETURN.
      ENDIF.

      lv_key_length = lv_key_end - lv_position.
      lv_key = iv_json+lv_position(lv_key_length).

      lv_position = skip_json_whitespace(
        iv_json     = iv_json
        iv_position = lv_key_end
      ).

      IF lv_position >= lv_length
         OR iv_json+lv_position(1) <> ':'.
        RETURN.
      ENDIF.

      ev_value_start = skip_json_whitespace(
        iv_json     = iv_json
        iv_position = lv_position + 1
      ).

      ev_value_end = get_json_value_end(
        iv_json  = iv_json
        iv_start = ev_value_start
      ).

      "Parametre tablodan buyuk harfle gelse de eslessin
      IF to_upper( lv_key ) = to_upper( |"{ iv_member }"| ).

        ev_comma_after = skip_json_whitespace(
          iv_json     = iv_json
          iv_position = ev_value_end
        ).

        IF ev_comma_after < lv_length
           AND iv_json+ev_comma_after(1) = ','.
          "Alan son alan değil
        ELSE.
          ev_comma_after = -1.
        ENDIF.

        rv_found = abap_true.
        RETURN.

      ENDIF.

      ev_comma_before = skip_json_whitespace(
        iv_json     = iv_json
        iv_position = ev_value_end
      ).

      IF ev_comma_before < lv_length
         AND iv_json+ev_comma_before(1) = ','.

        lv_position = ev_comma_before + 1.

      ELSE.

        RETURN.

      ENDIF.

    ENDWHILE.

  ENDMETHOD.