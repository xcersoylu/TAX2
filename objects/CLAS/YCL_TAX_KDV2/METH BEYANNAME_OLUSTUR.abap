  METHOD beyanname_olustur.
    TYPES:
      BEGIN OF ty_kdv2_create_donem,
        tip TYPE string,
        yil TYPE i,
        ay  TYPE string,
      END OF ty_kdv2_create_donem,

      BEGIN OF ty_kdv2_create_vergi_dairesi,
        kod TYPE string,
      END OF ty_kdv2_create_vergi_dairesi,

      BEGIN OF ty_kdv2_create_kayit,
        donem         TYPE ty_kdv2_create_donem,
        vergi_dairesi TYPE ty_kdv2_create_vergi_dairesi,
        sube_kod      TYPE string,
      END OF ty_kdv2_create_kayit,

      BEGIN OF ty_kdv2_create_request,
        kayit TYPE ty_kdv2_create_kayit,
      END OF ty_kdv2_create_request.
    DATA ls_request TYPE ty_kdv2_create_request.
    ls_request = VALUE #( kayit = VALUE #( donem = VALUE #( tip = 'AYLIK' yil = mv_fiscalyear ay = get_month( mv_fiscalperiod ) )
                                           vergi_dairesi = VALUE #( kod = ms_company_parameters-taxoffice ) )
                                    ).
    DATA(lv_json_formatted) = /ui2/cl_json=>serialize(
      data        = ls_request
      pretty_name = /ui2/cl_json=>pretty_mode-camel_case
    ).
    TRY.
        mo_log = NEW ycl_tax_save_log(  ).
        mo_log->create_log(
          EXPORTING
            iv_reportname   = 'KDV2'
            iv_companycode  = mv_companycode
            iv_fiscalyear   = mv_fiscalyear
            iv_fiscalperiod = mv_fiscalperiod
          IMPORTING
            ev_log_uuid     = mv_log_uuid
        ).
      CATCH cx_uuid_error.
    ENDTRY.
    TRY.
*        DATA(lo_http_destination) = cl_http_destination_provider=>create_by_url( CONV #( VALUE #( mt_report_parameters[ name = 'BEYANNAME_OLUSTUR' ]-value OPTIONAL ) ) ).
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
            i_uri_path = 'kdv2/beyanname'
        ).
        lo_web_http_request->set_text(
          EXPORTING
            i_text   = lv_json_formatted
        ).
        TRY.
            mo_log->save_json(
              EXPORTING
                iv_log_uuid  = mv_log_uuid
                iv_methodname = 'BEYANNAME_OLUSTUR'
                iv_request   = lv_json_formatted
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
          APPEND VALUE #( message = |Beyanname Oluştur Servisi HTTP Code: { es_http_status-code } Reason: { es_http_status-reason }| ) TO es_response-messages-error_messages.
          mo_log->update_log(
            iv_log_uuid   = mv_log_uuid
            iv_status     = 'HATA'
            iv_gib_status = CONV #( es_http_status-code )
          ).
          RETURN.
        ENDIF.
        IF es_response-data-id IS NOT INITIAL. "beyanname oluştu
          mo_log->update_log(
            iv_log_uuid      = mv_log_uuid
            iv_status        = 'BEYANNAME_OLUSTU'
            iv_gib_status    = CONV #( es_http_status-code )
            iv_beyanname_id  = CONV #( es_response-data-id )
            iv_beyanname_oid = CONV #( es_response-data-beyanname_oid )
          ).
        ELSE.
          mo_log->update_log(
            iv_log_uuid      = mv_log_uuid
            iv_status        = 'HATA'
            iv_gib_status    = CONV #( es_http_status-code )
          ).
        ENDIF.
      CATCH cx_http_dest_provider_error cx_web_http_client_error cx_web_message_error INTO DATA(lx_error).
        APPEND VALUE #( message = |Beyanname oluştur servisi çağrılamadı: { lx_error->get_text( ) }| )
          TO es_response-messages-error_messages.
        mo_log->update_log(
          iv_log_uuid = mv_log_uuid
          iv_status   = 'HATA'
        ).
    ENDTRY.
  ENDMETHOD.