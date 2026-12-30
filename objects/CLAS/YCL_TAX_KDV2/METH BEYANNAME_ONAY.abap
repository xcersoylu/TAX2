  METHOD beyanname_onay.
    IF mo_log IS INITIAL.
      mo_log = NEW ycl_tax_save_log(  ).
    ENDIF.
    IF mv_log_uuid IS INITIAL.
      mo_log->get_log_uuid(
        EXPORTING
          iv_reportname   = 'KDV2'
          iv_companycode  = mv_companycode
          iv_fiscalyear   =  mv_fiscalyear
          iv_fiscalperiod =  mv_fiscalperiod
        RECEIVING
          rv_log_uuid     = mv_log_uuid
      ).
    ENDIF.
    mo_log->update_log(
      iv_log_uuid      = mv_log_uuid
      iv_status        = 'BEYANNAME_ONAYLANIYOR'

    ).
    TRY.
*        DATA(lo_http_destination) = cl_http_destination_provider=>create_by_url( CONV #( VALUE #( mt_report_parameters[ name = 'BEYANNAME_ONAY' ]-value OPTIONAL ) ) ).
        DATA(lo_destination) = cl_http_destination_provider=>create_by_comm_arrangement( comm_scenario  = 'YCS_TAX_GIB'
                                                                                         service_id     = 'YOS_TAX_GIB_REST'
                                                                                         comm_system_id = CONV #( VALUE #( mt_report_parameters[ name = 'COMM_SYSTEM_ID' ]-value OPTIONAL ) ) ).
        DATA(lo_web_http_client) = cl_web_http_client_manager=>create_by_http_destination( lo_destination ) .
        DATA(lo_web_http_request) = lo_web_http_client->get_http_request( ).
        lo_web_http_request->set_header_fields( VALUE #( ( name = 'Accept' value = 'application/json' )
                                                         ( name = 'Content-Type' value = 'application/json' )
                                                         ( name = 'Authorization' value = |Bearer { ms_company_parameters-apikey }| )
                                                         ( name = 'CHANNEL' value = ms_company_parameters-channel )
                                                         ( name = 'MUKELLEF-VKN' value = ms_company_parameters-mvkn )
                                                         ( name = 'ENTEGRATOR' value = ms_company_parameters-entegrator ) ) ).
        lo_web_http_request->set_uri_path(
            i_uri_path = 'kdv2/beyanname/cokluOnayla'
        ).
        lo_web_http_request->set_text(
          EXPORTING
            i_text   = iv_json
        ).
        TRY.
            mo_log->save_json(
              EXPORTING
                iv_log_uuid  = mv_log_uuid
                iv_methodname = 'BEYANNAME_ONAY'
                iv_request   = iv_json
              IMPORTING
                ev_json_uuid = DATA(lv_json_uuid)
            ).
          CATCH cx_uuid_error.
        ENDTRY.
        DATA(lo_web_http_response) = lo_web_http_client->execute( if_web_http_client=>post ).
        DATA(lv_response) = lo_web_http_response->get_text( ).
        es_http_status = CORRESPONDING #( lo_web_http_response->get_status(  ) ).
        mo_log->update_json_response(
          iv_json_uuid = lv_json_uuid
          iv_response  = lv_response
        ).
*        xco_cp_json=>data->from_string( lv_response )->apply( VALUE #( ( xco_cp_json=>transformation->camel_case_to_underscore ) ) )->write_to( REF #( es_response ) ).
        /ui2/cl_json=>deserialize(
          EXPORTING
            json        = lv_response
            pretty_name = /ui2/cl_json=>pretty_mode-camel_case
          CHANGING
            data        = es_response
        ).
        IF es_http_status-code < 200 OR es_http_status-code >= 300.
          APPEND VALUE #( message = |Beyanname Onay Servisi HTTP Code: { es_http_status-code } Reason: { es_http_status-reason }| ) TO es_response-messages-error_messages.
          mo_log->update_log(
            iv_log_uuid   = mv_log_uuid
            iv_status     = 'HATA'
            iv_gib_status = CONV #( es_http_status-code )
          ).
          RETURN.
        ENDIF.
        IF es_response-messages-error_messages IS INITIAL.
          mo_log->update_log(
            iv_log_uuid      = mv_log_uuid
            iv_status        = 'BEYANNAME_ONAYLANDI'
            iv_gib_status    = CONV #( es_http_status-code )
            iv_approved      = 'X'
          ).
        ELSE.
          mo_log->update_log(
            iv_log_uuid      = mv_log_uuid
            iv_status        = 'HATA'
            iv_gib_status    = CONV #( es_http_status-code )
          ).
        ENDIF.
      CATCH cx_http_dest_provider_error cx_web_http_client_error cx_web_message_error INTO DATA(lx_error).
        APPEND VALUE #( message = |Beyanname onay servisi çağrılamadı: { lx_error->get_text( ) }| )
          TO es_response-messages-error_messages.
        mo_log->update_log(
          iv_log_uuid = mv_log_uuid
          iv_status   = 'HATA'
        ).
    ENDTRY.
  ENDMETHOD.