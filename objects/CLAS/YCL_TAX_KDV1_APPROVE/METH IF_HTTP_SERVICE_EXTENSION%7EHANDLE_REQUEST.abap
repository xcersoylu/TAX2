  METHOD if_http_service_extension~handle_request.
    DATA ls_json TYPE ytax_tt_kdv1_beyannameid.
    DATA(lv_request_body) = request->get_text( ).
    DATA(lv_get_method) = request->get_method( ).
    /ui2/cl_json=>deserialize( EXPORTING json = lv_request_body CHANGING data = ms_request ).
    ycl_tax_kdv1=>factory(
      EXPORTING
        iv_companycode = ms_request-companycode
        iv_fiscalyear = ms_request-fiscalyear
        iv_fiscalperiod = ms_request-fiscalperiod
      RECEIVING
        ro_object      = DATA(lo_kdv1)
    ).
    ls_json = CORRESPONDING #( ms_request-beyanname_id_list ).
    DATA(lv_json_formatted) = /ui2/cl_json=>serialize(
      data        = ls_json
      pretty_name = /ui2/cl_json=>pretty_mode-camel_case
    ).
    lo_kdv1->beyanname_onay(
      EXPORTING
        iv_json        = lv_json_formatted
      IMPORTING
        es_response    = DATA(ls_response)
        es_http_status = DATA(ls_http_status)
    ).
      IF ls_http_status-code >= 200 AND ls_http_status-code < 300 AND
         ls_response-messages-error_messages IS INITIAL.
        ycl_tax_kdv1=>fill_service_message(
          EXPORTING
            is_messages = ls_response-messages
            iv_step     = 'BEYANNAME_ONAY'
          CHANGING
            ct_messages = ms_response-messages
        ).
      endif.
  ENDMETHOD.