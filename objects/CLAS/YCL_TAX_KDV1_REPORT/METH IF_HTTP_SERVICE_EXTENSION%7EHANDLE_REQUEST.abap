  METHOD if_http_service_extension~handle_request.
    DATA(lv_request_body) = request->get_text( ).
    DATA(lv_get_method) = request->get_method( ).
    /ui2/cl_json=>deserialize( EXPORTING json = lv_request_body CHANGING data = ms_request ).
    ycl_tax_kdv1=>factory(
      EXPORTING
        iv_companycode = ms_request-companycode
        iv_fiscalyear  = ms_request-fiscalyear
        iv_fiscalperiod = ms_request-fiscalperiod
      RECEIVING
        ro_object      = DATA(lo_kdv1)
    ).
    lo_kdv1->get_documents(
      IMPORTING
        et_documents      = mt_document
        et_documents_item = mt_document_item
    ).
    lo_kdv1->create_hierarchy(
      EXPORTING
        it_documents      = mt_document
        it_documents_item = mt_document_item
      IMPORTING
        et_report_tree    = mt_tree
        et_report_detail  = mt_tree_detail
    ).
    ms_response-tree = mt_tree.
    ms_response-tree_detail = mt_tree_detail.

    DATA(lv_response_body) = /ui2/cl_json=>serialize( EXPORTING data = ms_response ).
    response->set_text( lv_response_body ).
    response->set_header_field( i_name = mc_header_content i_value = mc_content_type ).

  ENDMETHOD.