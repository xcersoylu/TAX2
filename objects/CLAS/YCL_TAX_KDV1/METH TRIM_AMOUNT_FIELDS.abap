  METHOD trim_amount_fields.

    DATA(lo_type) = cl_abap_typedescr=>describe_by_data( cs_data ).

    FIELD-SYMBOLS:
      <lv_component> TYPE any,
      <lt_table>     TYPE ANY TABLE,
      <ls_line>      TYPE any,
      <lv_string>    TYPE string.

    CASE lo_type->kind.

      WHEN cl_abap_typedescr=>kind_struct.

        DATA(lo_struct_type) = CAST cl_abap_structdescr( lo_type ).
        DATA(lt_components) = lo_struct_type->get_components( ).

        LOOP AT lt_components INTO DATA(ls_component).

          ASSIGN COMPONENT ls_component-name
            OF STRUCTURE cs_data TO <lv_component>.

          IF sy-subrc = 0.

            trim_amount_fields(
              EXPORTING
                iv_field_name = ls_component-name
              CHANGING
                cs_data       = <lv_component>
            ).

          ENDIF.

        ENDLOOP.

      WHEN cl_abap_typedescr=>kind_table.

        ASSIGN cs_data TO <lt_table>.

        IF <lt_table> IS ASSIGNED.

          LOOP AT <lt_table> ASSIGNING <ls_line>.

            trim_amount_fields(
              EXPORTING
                iv_field_name = iv_field_name
              CHANGING
                cs_data       = <ls_line>
            ).

          ENDLOOP.

        ENDIF.

      WHEN OTHERS.

        IF lo_type->type_kind = cl_abap_typedescr=>typekind_string.

          IF iv_field_name CS 'TUTAR'
          OR iv_field_name CS 'BEDEL'
          OR iv_field_name CS 'MATRAH'
          OR iv_field_name CS 'ALACAK'
          OR iv_field_name CS 'KDV'
          OR iv_field_name CS 'VERGI'
          OR iv_field_name CS 'TAHSIL'
          OR iv_field_name CS 'ODENEN'
          OR iv_field_name CS 'YUKLENILEN'
          OR iv_field_name CS 'TESLIM'
          OR iv_field_name CS 'IADE'.

            ASSIGN cs_data TO <lv_string>.

            IF <lv_string> IS ASSIGNED.

              REPLACE ALL OCCURRENCES OF REGEX '\s+$'
                IN <lv_string>
                WITH ''.

            ENDIF.

          ENDIF.

        ENDIF.

    ENDCASE.

  ENDMETHOD.