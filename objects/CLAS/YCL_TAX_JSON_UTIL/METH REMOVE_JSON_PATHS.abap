  METHOD remove_json_paths.

    DATA:
      lt_parts TYPE ty_t_json_path,
      lv_path  TYPE string.

    rv_json = iv_json.

    LOOP AT it_json_paths INTO lv_path.

      CLEAR lt_parts.

      SPLIT lv_path AT '.' INTO TABLE lt_parts.

      IF lt_parts IS INITIAL.
        CONTINUE.
      ENDIF.

      rv_json = remove_path_recursive(
        iv_value      = rv_json
        it_parts      = lt_parts
        iv_part_index = 1
      ).

    ENDLOOP.

  ENDMETHOD.