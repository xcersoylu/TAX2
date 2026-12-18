  METHOD remove_json_paths.

    DATA:
      lt_parts        TYPE STANDARD TABLE OF string WITH EMPTY KEY,
      lv_path         TYPE string,
      lv_json         TYPE string,
      lv_object_start TYPE i,
      lv_key_start    TYPE i,
      lv_value_start  TYPE i,
      lv_value_end    TYPE i,
      lv_comma_before TYPE i,
      lv_comma_after  TYPE i,
      lv_delete_start TYPE i,
      lv_delete_end   TYPE i,
      lv_length       TYPE i,
      lv_member       TYPE string,
      lv_found        TYPE abap_bool,
      lv_last_index   TYPE i.

    lv_json = iv_json.

    LOOP AT it_json_paths INTO lv_path.

      CLEAR lt_parts.

      SPLIT lv_path AT '.' INTO TABLE lt_parts.

      IF lt_parts IS INITIAL.
        CONTINUE.
      ENDIF.

      lv_object_start = 0.
      lv_last_index = lines( lt_parts ).

      LOOP AT lt_parts INTO lv_member.

        CLEAR:
          lv_key_start,
          lv_value_start,
          lv_value_end.

        lv_comma_before = -1.
        lv_comma_after  = -1.

        lv_found = find_json_member(
          EXPORTING
            iv_json         = lv_json
            iv_object_start = lv_object_start
            iv_member       = lv_member
          IMPORTING
            ev_key_start    = lv_key_start
            ev_value_start  = lv_value_start
            ev_value_end    = lv_value_end
            ev_comma_before = lv_comma_before
            ev_comma_after  = lv_comma_after
        ).

        IF lv_found = abap_false.
          EXIT.
        ENDIF.

        IF sy-tabix < lv_last_index.

          "Ara seviyeler nesne olmalı
          IF lv_value_start >= strlen( lv_json )
             OR lv_json+lv_value_start(1) <> '{'.
            EXIT.
          ENDIF.

          lv_object_start = lv_value_start.

        ELSE.

          "Hedef alan bulundu, silme sınırlarını belirle
          IF lv_comma_after >= 0.

            "Arkasında başka alan varsa: hedef alan + sonraki virgül
            lv_delete_start = lv_key_start.
            lv_delete_end   = lv_comma_after + 1.

          ELSEIF lv_comma_before >= 0.

            "Son alansa: önceki virgül + hedef alan
            lv_delete_start = lv_comma_before.
            lv_delete_end   = lv_value_end.

          ELSE.

            "Nesnedeki tek alansa
            lv_delete_start = lv_key_start.
            lv_delete_end   = lv_value_end.

          ENDIF.

          lv_length = strlen( lv_json ).

          "JSON'un geri kalanını değiştirmeden birleştir
          DATA(lv_json_before) = ``.
          DATA(lv_json_after)  = ``.

          IF lv_delete_start > 0.
            lv_json_before = lv_json+0(lv_delete_start).
          ENDIF.

          IF lv_delete_end < lv_length.
            DATA(lv_remaining_length) = lv_length - lv_delete_end.
            lv_json_after = lv_json+lv_delete_end(lv_remaining_length).
          ENDIF.

          lv_json = lv_json_before && lv_json_after.

        ENDIF.

      ENDLOOP.

    ENDLOOP.

    rv_json = lv_json.

  ENDMETHOD.