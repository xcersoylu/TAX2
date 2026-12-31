  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
    INSERT `REQUESTJSON`  INTO TABLE et_requested_orig_elements.
    INSERT `RESPONSEJSON` INTO TABLE et_requested_orig_elements.
  ENDMETHOD.