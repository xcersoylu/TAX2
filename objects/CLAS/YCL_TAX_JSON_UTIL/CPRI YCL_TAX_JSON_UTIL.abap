  PRIVATE SECTION.

    CLASS-METHODS skip_json_whitespace
      IMPORTING
        iv_json            TYPE string
        iv_position        TYPE i
      RETURNING
        VALUE(rv_position) TYPE i.

    CLASS-METHODS get_json_value_end
      IMPORTING
        iv_json       TYPE string
        iv_start      TYPE i
      RETURNING
        VALUE(rv_end) TYPE i.

    CLASS-METHODS find_json_member
      IMPORTING
        iv_json         TYPE string
        iv_object_start TYPE i
        iv_member       TYPE string
      EXPORTING
        ev_key_start    TYPE i
        ev_value_start  TYPE i
        ev_value_end    TYPE i
        ev_comma_before TYPE i
        ev_comma_after  TYPE i
      RETURNING
        VALUE(rv_found) TYPE abap_bool.

    CLASS-METHODS remove_path_recursive
      IMPORTING
        iv_value        TYPE string
        it_parts        TYPE ty_t_json_path
        iv_part_index   TYPE i
      RETURNING
        VALUE(rv_value) TYPE string.
