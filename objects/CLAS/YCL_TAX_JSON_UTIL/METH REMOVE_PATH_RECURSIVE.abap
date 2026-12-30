METHOD remove_path_recursive.

  DATA:
    lv_position      TYPE i,
    lv_key_start     TYPE i,
    lv_value_start   TYPE i,
    lv_value_end     TYPE i,
    lv_comma_before  TYPE i,
    lv_comma_after   TYPE i,
    lv_delete_start  TYPE i,
    lv_delete_end    TYPE i,
    lv_length        TYPE i,
    lv_cursor        TYPE i,
    lv_element_start TYPE i,
    lv_element_end   TYPE i,
    lv_part_count    TYPE i,
    lv_offset        TYPE i,
    lv_sub_len       TYPE i,
    lv_member        TYPE string,
    lv_child         TYPE string,
    lv_before        TYPE string,
    lv_after         TYPE string,
    lv_result        TYPE string,
    lv_char          TYPE c LENGTH 1,
    lv_found         TYPE abap_bool.

  rv_value = iv_value.

  lv_length = strlen( iv_value ).
  lv_part_count = lines( it_parts ).

  IF iv_part_index > lv_part_count OR lv_length = 0.
    RETURN.
  ENDIF.

  lv_position = skip_json_whitespace(
    iv_json     = iv_value
    iv_position = 0
  ).

  IF lv_position >= lv_length.
    RETURN.
  ENDIF.

  lv_char = iv_value+lv_position(1).

  "--------------------------------------------------
  " ARRAY: Dizinin bütün elemanlarına uygula
  "--------------------------------------------------
  IF lv_char = '['.

    lv_cursor = lv_position + 1.
    CLEAR lv_result.

    lv_offset = 0.
    lv_sub_len = lv_cursor.
    lv_result = iv_value+lv_offset(lv_sub_len).

    WHILE lv_cursor < lv_length.

      lv_element_start = skip_json_whitespace(
        iv_json     = iv_value
        iv_position = lv_cursor
      ).

      "Eleman öncesindeki boşlukları koru
      IF lv_element_start > lv_cursor.

        lv_offset = lv_cursor.
        lv_sub_len = lv_element_start - lv_cursor.

        lv_result = lv_result &&
          iv_value+lv_offset(lv_sub_len).

      ENDIF.

      IF lv_element_start >= lv_length.
        EXIT.
      ENDIF.

      lv_char = iv_value+lv_element_start(1).

      "Dizi sonu
      IF lv_char = ']'.

        lv_offset = lv_element_start.
        lv_sub_len = lv_length - lv_element_start.

        lv_result = lv_result &&
          iv_value+lv_offset(lv_sub_len).

        EXIT.

      ENDIF.

      "Mevcut dizi elemanının bitişini bul
      lv_element_end = get_json_value_end(
        iv_json  = iv_value
        iv_start = lv_element_start
      ).

      IF lv_element_end <= lv_element_start.
        EXIT.
      ENDIF.

      lv_offset = lv_element_start.
      lv_sub_len = lv_element_end - lv_element_start.

      lv_child = iv_value+lv_offset(lv_sub_len).

      "Aynı path seviyesini dizi elemanına uygula
      lv_child = remove_path_recursive(
        iv_value      = lv_child
        it_parts      = it_parts
        iv_part_index = iv_part_index + 1
      ).

      lv_result = lv_result && lv_child.

      lv_cursor = lv_element_end.

      "Eleman sonrasındaki boşlukları koru
      lv_element_start = skip_json_whitespace(
        iv_json     = iv_value
        iv_position = lv_cursor
      ).

      IF lv_element_start > lv_cursor.

        lv_offset = lv_cursor.
        lv_sub_len = lv_element_start - lv_cursor.

        lv_result = lv_result &&
          iv_value+lv_offset(lv_sub_len).

      ENDIF.

      IF lv_element_start >= lv_length.
        EXIT.
      ENDIF.

      lv_char = iv_value+lv_element_start(1).

      IF lv_char = ','.

        lv_result = lv_result && ','.
        lv_cursor = lv_element_start + 1.

      ELSE.

        lv_offset = lv_element_start.
        lv_sub_len = lv_length - lv_element_start.

        lv_result = lv_result &&
          iv_value+lv_offset(lv_sub_len).

        EXIT.

      ENDIF.

    ENDWHILE.

    rv_value = lv_result.
    RETURN.

  ENDIF.


  "--------------------------------------------------
  " OBJECT: İstenen alanı bul
  "--------------------------------------------------
  IF lv_char <> '{'.
    RETURN.
  ENDIF.

  READ TABLE it_parts
    INDEX iv_part_index
    INTO lv_member.

  IF sy-subrc <> 0.
    RETURN.
  ENDIF.

  lv_found = find_json_member(
    EXPORTING
      iv_json         = iv_value
      iv_object_start = lv_position
      iv_member       = lv_member
    IMPORTING
      ev_key_start    = lv_key_start
      ev_value_start  = lv_value_start
      ev_value_end    = lv_value_end
      ev_comma_before = lv_comma_before
      ev_comma_after  = lv_comma_after
  ).

  IF lv_found = abap_false.
    RETURN.
  ENDIF.


  "--------------------------------------------------
  " SON SEVİYE: Alanı sil
  "--------------------------------------------------
  IF iv_part_index = lv_part_count.

    IF lv_comma_after >= 0.

      lv_delete_start = lv_key_start.
      lv_delete_end   = lv_comma_after + 1.

    ELSEIF lv_comma_before >= 0.

      lv_delete_start = lv_comma_before.
      lv_delete_end   = lv_value_end.

    ELSE.

      lv_delete_start = lv_key_start.
      lv_delete_end   = lv_value_end.

    ENDIF.

    CLEAR:
      lv_before,
      lv_after.

    IF lv_delete_start > 0.

      lv_offset = 0.
      lv_sub_len = lv_delete_start.

      lv_before = iv_value+lv_offset(lv_sub_len).

    ENDIF.

    IF lv_delete_end < lv_length.

      lv_offset = lv_delete_end.
      lv_sub_len = lv_length - lv_delete_end.

      lv_after = iv_value+lv_offset(lv_sub_len).

    ENDIF.

    rv_value = lv_before && lv_after.

    RETURN.

  ENDIF.


  "--------------------------------------------------
  " ARA SEVİYE: Bir sonraki seviyeye ilerle
  "--------------------------------------------------
  lv_offset = lv_value_start.
  lv_sub_len = lv_value_end - lv_value_start.

  lv_child = iv_value+lv_offset(lv_sub_len).

  lv_child = remove_path_recursive(
    iv_value      = lv_child
    it_parts      = it_parts
    iv_part_index = iv_part_index + 1
  ).

  CLEAR:
    lv_before,
    lv_after.

  IF lv_value_start > 0.

    lv_offset = 0.
    lv_sub_len = lv_value_start.

    lv_before = iv_value+lv_offset(lv_sub_len).

  ENDIF.

  IF lv_value_end < lv_length.

    lv_offset = lv_value_end.
    lv_sub_len = lv_length - lv_value_end.

    lv_after = iv_value+lv_offset(lv_sub_len).

  ENDIF.

  rv_value = lv_before && lv_child && lv_after.

ENDMETHOD.