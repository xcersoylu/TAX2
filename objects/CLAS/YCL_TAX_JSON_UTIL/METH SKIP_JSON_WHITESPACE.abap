  METHOD skip_json_whitespace.

    DATA:
      lv_char   TYPE c LENGTH 1,
      lv_length TYPE i.

    rv_position = iv_position.
    lv_length = strlen( iv_json ).

    WHILE rv_position < lv_length.

      lv_char = iv_json+rv_position(1).

      IF lv_char = space
         OR lv_char = cl_abap_char_utilities=>horizontal_tab
         OR lv_char = cl_abap_char_utilities=>newline
         OR lv_char = cl_abap_char_utilities=>cr_lf.

        rv_position = rv_position + 1.

      ELSE.

        EXIT.

      ENDIF.

    ENDWHILE.

  ENDMETHOD.