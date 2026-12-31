  METHOD format_json.
    rv_json = iv_json.
    CHECK iv_json IS NOT INITIAL.

    TRY.
        DATA(lo_reader) = cl_sxml_string_reader=>create(
          cl_abap_conv_codepage=>create_out( )->convert( iv_json ) ).
        DATA(lo_writer) = cl_sxml_string_writer=>create( type = if_sxml=>co_xt_json ).
        lo_writer->if_sxml_writer~set_option( option = if_sxml_writer=>co_opt_linebreaks ).
        lo_writer->if_sxml_writer~set_option( option = if_sxml_writer=>co_opt_indent ).

        lo_reader->next_node( ).
        lo_reader->skip_node( lo_writer ).

        rv_json = cl_abap_conv_codepage=>create_in( )->convert( lo_writer->get_output( ) ).
      CATCH cx_root.
        " Geçerli JSON değilse ham metin gösterilir
        rv_json = iv_json.
    ENDTRY.
  ENDMETHOD.