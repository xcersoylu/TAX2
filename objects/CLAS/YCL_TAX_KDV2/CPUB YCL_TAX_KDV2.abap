CLASS ycl_tax_kdv2 DEFINITION
  PUBLIC
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES :

      BEGIN OF ty_donem,
        tip TYPE string,
        yil TYPE i,
        ay  TYPE string,
      END OF ty_donem.

    TYPES: BEGIN OF ty_vergidairesi,
             kod TYPE string,
           END OF ty_vergidairesi.

    TYPES: BEGIN OF ty_idari,
             donem         TYPE ty_donem,
             vergi_dairesi TYPE ty_vergidairesi,
             sube_kod      TYPE string,
           END OF ty_idari.

    TYPES: BEGIN OF ty_sifat,
             tip            TYPE string,
             ad_soyad_unvan TYPE string,
             tckn           TYPE string,
             vkn            TYPE string,
             eposta         TYPE string,
             telefon        TYPE string,
           END OF ty_sifat.

    TYPES: BEGIN OF ty_duzenleyen,
             tckn           TYPE string,
             vkn            TYPE string,
             ad_soyad_unvan TYPE string,
             eposta         TYPE string,
             telefon        TYPE string,
           END OF ty_duzenleyen.

    TYPES: BEGIN OF ty_satici,
             tckn         TYPE string,
             vkn          TYPE string,
             adsoyadunvan TYPE string,
           END OF ty_satici.

    TYPES: BEGIN OF ty_faturabelge,
             tur        TYPE string,
             tarih      TYPE string,
             serisirano TYPE string,
           END OF ty_faturabelge.

    TYPES: BEGIN OF ty_ithalat,
             islemturu           TYPE string,
             odemeninmuhteviyati TYPE string,
             tarih               TYPE string,
             sayi                TYPE string,
           END OF ty_ithalat.

    TYPES ty_t_ithalat TYPE STANDARD TABLE OF ty_ithalat
                       WITH EMPTY KEY.

    TYPES: BEGIN OF ty_tamtevkifat,
             satici               TYPE ty_satici,
             faturavebenzeribelge TYPE ty_faturabelge,
             islemturu            TYPE string,
             kdvharicislemtutari  TYPE string,
             kdvorani             TYPE decfloat34,
           END OF ty_tamtevkifat.

    TYPES ty_t_tamtevkifat TYPE STANDARD TABLE OF ty_tamtevkifat
                           WITH EMPTY KEY.

    TYPES: BEGIN OF ty_kdvkesinti,
             islem_turu          TYPE string,
             odeme_turu          TYPE string,
             ad_soyad_unvan      TYPE string,
             tckn                TYPE string,
             vkn                 TYPE string,
             kimlik_numarasi     TYPE string,
             vergiye_tabi_matrah TYPE string,
             kdv_orani           TYPE decfloat34,
             tevkifat_orani      TYPE decfloat34,
           END OF ty_kdvkesinti.

    TYPES ty_t_kdvkesinti TYPE STANDARD TABLE OF ty_kdvkesinti
                          WITH EMPTY KEY.

    TYPES: BEGIN OF ty_ekler,
             tam_tevkifat_ithalat  TYPE ty_t_ithalat,
             istege_bagli_tevkifat TYPE ty_t_tamtevkifat,
             kdv_kesinti_bildirim  TYPE ty_t_kdvkesinti,
           END OF ty_ekler.

    TYPES: BEGIN OF ty_vergibildirimi,
             ilave_edilecek_kdv      TYPE string,
             ihtirazi_kayit_aciklama TYPE string,
             duzeltme_aciklama       TYPE string,
           END OF ty_vergibildirimi.

    TYPES: BEGIN OF ty_request,
             idari_bilgiler  TYPE ty_idari,
             sifat           TYPE ty_sifat,
             duzenleyen      TYPE ty_duzenleyen,
             ekler           TYPE ty_ekler,
             vergi_bildirimi TYPE ty_vergibildirimi,
             duzeltme_mi     TYPE abap_bool,
           END OF ty_request,

           BEGIN OF ty_kdv2_message,
             message            TYPE string,
             message_type       TYPE string,
             message_identifier TYPE string,
             message_code       TYPE string,
           END OF ty_kdv2_message,

           tt_kdv2_message TYPE STANDARD TABLE OF ty_kdv2_message
                             WITH EMPTY KEY,

           BEGIN OF ty_kdv2_messages,
             success_messages TYPE tt_kdv2_message,
             error_messages   TYPE tt_kdv2_message,
             warning_messages TYPE tt_kdv2_message,
             info_messages    TYPE tt_kdv2_message,
           END OF ty_kdv2_messages,
           BEGIN OF ty_kdv2_donem,
             tip TYPE string,
             yil TYPE i,
             ay  TYPE string,
           END OF ty_kdv2_donem,
           BEGIN OF ty_kdv2_vergi_dairesi,
             ad      TYPE string,
             kod     TYPE string,
             orgo_id TYPE string,
           END OF ty_kdv2_vergi_dairesi,
           BEGIN OF ty_kdv2_response_data,
             beyanname_versiyonu     TYPE string,
             id                      TYPE string,
             beyanname_oid           TYPE string,
             beyanname_versiyon      TYPE i,
             donem                   TYPE ty_kdv2_donem,
             durum                   TYPE string,
             vergi_dairesi           TYPE ty_kdv2_vergi_dairesi,
             duzeltme_beyannamesi_mi TYPE abap_bool,
             duzeltme_aciklama       TYPE string,
             ihtirazi_kayit_aciklama TYPE string,
             onay_tarihi             TYPE string,
             evrak_ile_iliskili_mi   TYPE abap_bool,
             olusturma_tarihi        TYPE string,
             guncellenme_tarihi      TYPE string,
           END OF ty_kdv2_response_data,
           BEGIN OF ty_kdv2_create_response,
             data     TYPE ty_kdv2_response_data,
             messages TYPE ty_kdv2_messages,
             trace_id TYPE string,
           END OF ty_kdv2_create_response,
           BEGIN OF ty_kdv2_onay_data,
             beyanname_id   TYPE string,
             odenecek_tutar TYPE string,
           END OF ty_kdv2_onay_data,
           BEGIN OF ty_kdv2_onay_response,
             data     TYPE ty_kdv2_onay_data,
             messages TYPE ty_kdv2_messages,
             trace_id TYPE string,
           END OF ty_kdv2_onay_response,
           BEGIN OF http_status,
             code   TYPE i,
             reason TYPE string,
           END OF http_status .

    DATA ms_json TYPE ty_request.
    DATA mv_companycode TYPE bukrs.
    DATA mv_fiscalyear TYPE gjahr.
    DATA mv_fiscalperiod TYPE monat.
    DATA ms_company_parameters TYPE ytax_t_com_param.
    DATA mt_report_parameters TYPE TABLE OF ytax_t_rep_param.
    DATA mv_log_uuid TYPE sysuuid_x16.
    DATA mo_log TYPE REF TO ycl_tax_save_log.
    CLASS-METHODS factory IMPORTING iv_companycode   TYPE bukrs
                                    iv_fiscalyear    TYPE gjahr
                                    iv_fiscalperiod  TYPE monat
                          RETURNING VALUE(ro_object) TYPE REF TO ycl_tax_kdv2.
    METHODS constructor
      IMPORTING
        iv_companycode  TYPE bukrs
        iv_fiscalyear   TYPE gjahr
        iv_fiscalperiod TYPE monat.
    METHODS fill_beyanname_toplu_json IMPORTING it_report_tree   TYPE ytax_tt_kdv2_report
                                                it_report_detail TYPE ytax_tt_kdv2_report_detail
                                      RETURNING VALUE(rs_json)   TYPE ty_request.
    METHODS beyanname_olustur EXPORTING es_response    TYPE ty_kdv2_create_response
                                        es_http_status TYPE http_status.
    METHODS beyanname_toplu IMPORTING iv_json TYPE string EXPORTING es_response    TYPE ty_kdv2_create_response
                                                                    es_http_status TYPE http_status.
    METHODS get_documents EXPORTING et_documents      TYPE ytax_tt_kdv2_document
                                    et_documents_item TYPE ytax_tt_kdv2_document_item.
    METHODS create_hierarchy IMPORTING it_documents      TYPE ytax_tt_kdv2_document
                                       it_documents_item TYPE ytax_tt_kdv2_document_item
                             EXPORTING et_report_tree    TYPE ytax_tt_kdv2_report
                                       et_report_detail  TYPE ytax_tt_kdv2_report_detail.
    CLASS-METHODS fill_service_message IMPORTING is_messages TYPE ty_kdv2_create_response-messages
                                                 iv_step     TYPE string
                                       CHANGING  ct_messages TYPE ytax_tt_kdv2_service_message.
    METHODS beyanname_onay IMPORTING iv_json TYPE string EXPORTING es_response    TYPE ty_kdv2_onay_response
                                                                   es_http_status TYPE http_status.