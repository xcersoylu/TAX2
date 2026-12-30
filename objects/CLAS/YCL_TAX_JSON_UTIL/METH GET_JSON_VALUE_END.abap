  METHOD get_json_value_end.

    DATA:
      lv_length       TYPE i,
      lv_position     TYPE i,
      lv_char         TYPE c LENGTH 1,
      lv_curly_depth  TYPE i,
      lv_square_depth TYPE i,
      lv_in_string    TYPE abap_bool,
      lv_escape       TYPE abap_bool.

    lv_length = strlen( iv_json ).
    rv_end = iv_start.

    IF iv_start >= lv_length.
      RETURN.
    ENDIF.

    lv_char = iv_json+iv_start(1).

    "STRING
    IF lv_char = '"'.

      lv_position = iv_start + 1.

      WHILE lv_position < lv_length.

        lv_char = iv_json+lv_position(1).

        IF lv_escape = abap_true.

          lv_escape = abap_false.

        ELSEIF lv_char = '\'.

          lv_escape = abap_true.

        ELSEIF lv_char = '"'.

          rv_end = lv_position + 1.
          RETURN.

        ENDIF.

        lv_position = lv_position + 1.

      ENDWHILE.

      RETURN.

    ENDIF.


    "OBJECT veya ARRAY
    IF lv_char = '{' OR lv_char = '['.

      IF lv_char = '{'.
        lv_curly_depth = 1.
      ELSE.
        lv_square_depth = 1.
      ENDIF.

      lv_position = iv_start + 1.

      WHILE lv_position < lv_length.

        lv_char = iv_json+lv_position(1).

        IF lv_in_string = abap_true.

          IF lv_escape = abap_true.

            lv_escape = abap_false.

          ELSEIF lv_char = '\'.

            lv_escape = abap_true.

          ELSEIF lv_char = '"'.

            lv_in_string = abap_false.

          ENDIF.

        ELSE.

          CASE lv_char.

            WHEN '"'.
              lv_in_string = abap_true.

            WHEN '{'.
              lv_curly_depth = lv_curly_depth + 1.

            WHEN '}'.
              lv_curly_depth = lv_curly_depth - 1.

            WHEN '['.
              lv_square_depth = lv_square_depth + 1.

            WHEN ']'.
              lv_square_depth = lv_square_depth - 1.

          ENDCASE.

          IF lv_curly_depth = 0
             AND lv_square_depth = 0.

            rv_end = lv_position + 1.
            RETURN.

          ENDIF.

        ENDIF.

        lv_position = lv_position + 1.

      ENDWHILE.

      RETURN.

    ENDIF.


    "NUMBER, TRUE, FALSE, NULL
    lv_position = iv_start.

    WHILE lv_position < lv_length.

      lv_char = iv_json+lv_position(1).

      IF lv_char = ','
         OR lv_char = '}'
         OR lv_char = ']'.

        EXIT.

      ENDIF.

      lv_position = lv_position + 1.

    ENDWHILE.

    rv_end = lv_position.

  ENDMETHOD.