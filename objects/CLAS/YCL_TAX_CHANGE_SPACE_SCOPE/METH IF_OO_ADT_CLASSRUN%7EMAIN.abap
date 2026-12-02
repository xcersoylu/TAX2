  METHOD if_oo_adt_classrun~main.
    DATA(lo_scope_api) =
      cl_aps_bc_scope_change_api=>create_instance( ).

    lo_scope_api->scope(
      EXPORTING
        it_object_scope = VALUE #(
          pgmid = if_aps_bc_scope_change_api=>gc_tadir_pgmid-r3tr
          scope_state = if_aps_bc_scope_change_api=>gc_scope_state-on

          " Space Template
          ( object = if_aps_bc_scope_change_api=>gc_tadir_object-uist
            obj_name = 'ZTAX_LP_CUST_SPACE' )

          " Page Template
          ( object = if_aps_bc_scope_change_api=>gc_tadir_object-uipg
            obj_name = 'ZTAX_LP_KDV1_CUST_PAGE' )
        )
        iv_simulate = abap_false
        iv_force    = abap_false

      IMPORTING
        et_object_result = DATA(lt_results)
        et_message       = DATA(lt_messages)
    ).

    out->write( lt_results ).
    out->write( lt_messages ).
  ENDMETHOD.