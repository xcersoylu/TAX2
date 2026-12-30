CLASS ycl_tax_json_util DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES ty_t_json_path TYPE STANDARD TABLE OF string WITH EMPTY KEY.

    CLASS-METHODS remove_json_paths
      IMPORTING
        iv_json        TYPE string
        it_json_paths  TYPE ty_t_json_path
      RETURNING
        VALUE(rv_json) TYPE string.
