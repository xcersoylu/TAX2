  METHOD if_sadl_exit_calc_element_read~calculate.
    DATA lt_data TYPE STANDARD TABLE OF yc_tax_ddl_wsjson WITH DEFAULT KEY.

    lt_data = CORRESPONDING #( it_original_data ).

    LOOP AT lt_data ASSIGNING FIELD-SYMBOL(<ls_data>).
      <ls_data>-RequestPretty  = format_json( <ls_data>-RequestJson ).
      <ls_data>-ResponsePretty = format_json( <ls_data>-ResponseJson ).
    ENDLOOP.

    ct_calculated_data = CORRESPONDING #( lt_data ).
  ENDMETHOD.