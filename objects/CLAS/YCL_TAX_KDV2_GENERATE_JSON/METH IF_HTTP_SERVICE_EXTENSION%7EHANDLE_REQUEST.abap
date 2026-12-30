  METHOD if_http_service_extension~handle_request.
    DATA(lv_request_body) = request->get_text( ).
    DATA(lv_get_method) = request->get_method( ).
    /ui2/cl_json=>deserialize( EXPORTING json = lv_request_body CHANGING data = ms_request ).
    ycl_tax_kdv2=>factory(
      EXPORTING
        iv_companycode = ms_request-companycode
        iv_fiscalyear = ms_request-fiscalyear
        iv_fiscalperiod = ms_request-fiscalperiod
      RECEIVING
        ro_object      = DATA(lo_kdv2)
    ).

    lo_kdv2->fill_beyanname_toplu_json(
      it_report_tree   = ms_request-tree
      it_report_detail = ms_request-tree_detail
    ).
    DATA(ls_json) = lo_kdv2->ms_json.

    DATA(lv_json_formatted) = /ui2/cl_json=>serialize(
      data        = ls_json
      pretty_name = /ui2/cl_json=>pretty_mode-camel_case
    ).
*30 karakter sınırından dolayı bazı alanların adı değiştiriliyor.
    REPLACE ALL OCCURRENCES OF
      '"tamTevkifatIthalat"'
      IN lv_json_formatted
      WITH '"tamTevkifatKapsamindaIthalat"'.

    REPLACE ALL OCCURRENCES OF
      '"istegeBagliTevkifat"'
      IN lv_json_formatted
      WITH '"istegeBagliTamTevkifat"'.

    REPLACE ALL OCCURRENCES OF
      '"kdvKesintiBildirim"'
      IN lv_json_formatted
      WITH '"kdvKesintisiYapilanlaraAitBildirim"'.
****************************************************************
*Json dan kaldırılacak node var mı ?
    DATA lt_json_paths TYPE ycl_tax_json_util=>ty_t_json_path.

    SELECT value
      FROM ytax_t_rep_param
      WHERE companycode = @ms_request-companycode
        AND reportname  = 'KDV2'
        AND name        LIKE 'JSON_EXCLUDE%'
      INTO TABLE @DATA(lt_json_parameters).
    IF sy-subrc = 0.
      LOOP AT lt_json_parameters INTO DATA(lv_json_parameter).

        IF lv_json_parameter IS NOT INITIAL.
          APPEND CONV string( lv_json_parameter ) TO lt_json_paths.
        ENDIF.

      ENDLOOP.

      lv_json_formatted = ycl_tax_json_util=>remove_json_paths(
        iv_json       = lv_json_formatted
        it_json_paths = lt_json_paths
      ).
    ENDIF.
    ms_response-kdv2_json = lv_json_formatted.
    IF ms_request-send_gib = abap_true.
      SELECT SINGLE * FROM ytax_t_wslog WHERE companycode = @ms_request-companycode
                                          AND fiscalyear = @ms_request-fiscalyear
                                          AND fiscalperiod = @ms_request-fiscalperiod
                                          AND reportname = 'KDV2'
       INTO @DATA(ls_wslog)."aynı döneme daha önceden yaratılmış ID var mı
      IF ls_wslog-beyanname_id IS INITIAL. "beyanname yok.
        lo_kdv2->beyanname_olustur(
          IMPORTING
            es_response    = DATA(ls_beyanname_olustur_response)
            es_http_status = DATA(ls_beyanname_olustur_status)
        ).
        IF ls_beyanname_olustur_status-code >= 200 AND ls_beyanname_olustur_status-code < 300 AND
           ls_beyanname_olustur_response-data-id IS NOT INITIAL AND
           ls_beyanname_olustur_response-data-beyanname_oid IS NOT INITIAL AND
           ls_beyanname_olustur_response-messages-error_messages IS INITIAL.
          ms_response-id = ls_beyanname_olustur_response-data-id.
          lo_kdv2->beyanname_toplu(
            EXPORTING
              iv_json        = ms_response-kdv2_json
            IMPORTING
              es_response    = DATA(ls_beyanname_toplu_response)
              es_http_status = DATA(ls_beyanname_toplu_status)
          ).
          "TODO hepsi yüklenmezse nolacak.
          ycl_tax_kdv2=>fill_service_message(
            EXPORTING
              is_messages = ls_beyanname_toplu_response-messages
              iv_step     = 'BEYANNAME_TOPLU'
            CHANGING
              ct_messages = ms_response-messages
          ).
        ELSE.
          ycl_tax_kdv2=>fill_service_message(
            EXPORTING
              is_messages = ls_beyanname_olustur_response-messages
              iv_step     = 'BEYANNAME_OLUSTUR'
            CHANGING
              ct_messages = ms_response-messages
          ).
        ENDIF.
      ELSE.
        IF ls_wslog-approved IS INITIAL."ID alınmış ama onaylanmamış yükleme yapılabilir.
          lo_kdv2->beyanname_toplu(
            EXPORTING
              iv_json        = ms_response-kdv2_json
            IMPORTING
              es_response    = ls_beyanname_toplu_response
              es_http_status = ls_beyanname_toplu_status
          ).
          "TODO hepsi yüklenmezse nolacak.
          ycl_tax_kdv2=>fill_service_message(
            EXPORTING
              is_messages = ls_beyanname_toplu_response-messages
              iv_step     = 'BEYANNAME_TOPLU'
            CHANGING
              ct_messages = ms_response-messages
          ).
        ELSE."beyanname onaylanmış.
          ms_response-id = ls_wslog-beyanname_id.
          APPEND VALUE #( message_type = 'E' message = 'Onaylanmış Beyanname mevcut' ) TO ms_response-messages.
        ENDIF.
      ENDIF.
    ENDIF.
    DATA(lv_response_body) = /ui2/cl_json=>serialize( EXPORTING data = ms_response ).
    response->set_text( lv_response_body ).
    response->set_header_field( i_name = mc_header_content i_value = mc_content_type ).
  ENDMETHOD.