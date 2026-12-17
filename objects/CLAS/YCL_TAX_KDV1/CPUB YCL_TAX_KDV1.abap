CLASS ycl_tax_kdv1 DEFINITION
  PUBLIC
  CREATE PUBLIC .

  PUBLIC SECTION.
    "-------------------- Idari bilgiler --------------------
    TYPES: BEGIN OF ty_donem,
             tip TYPE string,
             yil TYPE i,
             ay  TYPE string,
           END OF ty_donem.

    TYPES: BEGIN OF ty_vergi_dairesi,
             kod TYPE string,
           END OF ty_vergi_dairesi.

    TYPES: BEGIN OF ty_idari_bilgiler,
             donem         TYPE ty_donem,
             vergi_dairesi TYPE ty_vergi_dairesi,
           END OF ty_idari_bilgiler.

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

    "-------------------- Ortak alt yapilar --------------------
    TYPES: BEGIN OF ty_alici_kimlik,
             kimlik_turu TYPE string,
             kimlik_no   TYPE string,
           END OF ty_alici_kimlik.

    TYPES: BEGIN OF ty_alici_kimlikli,
             kimlik         TYPE ty_alici_kimlik,
             ad_soyad_unvan TYPE string,
           END OF ty_alici_kimlikli.

    TYPES: BEGIN OF ty_duzenlenme_tarihi,
             duzenlenen_ay  TYPE string,
             duzenlenen_yil TYPE i,
           END OF ty_duzenlenme_tarihi.

    TYPES: BEGIN OF ty_alici,
             tc_kimlik_no    TYPE string,
             vergi_kimlik_no TYPE string,
             adi_soyadi      TYPE string,
           END OF ty_alici.

    TYPES: BEGIN OF ty_fatura,
             tur          TYPE string,
             tarih        TYPE string,
             seri_sira_no TYPE string,
           END OF ty_fatura.

    TYPES: BEGIN OF ty_kismi_tevkifat,
             islem_turu              TYPE string,
             alici                   TYPE ty_alici,
             fatura_ve_benzeri_belge TYPE ty_fatura,
             kdv_haric_islem_tutari  TYPE string,
             kdv_orani               TYPE decfloat34,
             tevkifat_orani          TYPE decfloat34,
           END OF ty_kismi_tevkifat.
    TYPES ty_t_kismi_tevkifat TYPE STANDARD TABLE OF ty_kismi_tevkifat WITH EMPTY KEY.

    TYPES: BEGIN OF ty_istege_bagli_tam_tevkifat,
             alici                   TYPE ty_alici,
             fatura_ve_benzeri_belge TYPE ty_fatura,
             islem_turu              TYPE string,
             kdv_haric_islem_tutari  TYPE string,
             kdv_orani               TYPE decfloat34,
           END OF ty_istege_bagli_tam_tevkifat.
    TYPES ty_t_istege_bagli_tam_tevkifat TYPE STANDARD TABLE OF ty_istege_bagli_tam_tevkifat WITH EMPTY KEY.

    TYPES: BEGIN OF ty_kdv107,
             duzenlenme_tarihi              TYPE ty_duzenlenme_tarihi,
             faturalarin_toplam_kdv_tutari  TYPE string,
             indirim_konusu_yapilan_kdv_tut TYPE string,
           END OF ty_kdv107.
    TYPES ty_t_kdv107 TYPE STANDARD TABLE OF ty_kdv107 WITH EMPTY KEY.

    TYPES: BEGIN OF ty_degersiz_alacak,
             tutar TYPE string,
             kdv   TYPE string,
             tarih TYPE string,
           END OF ty_degersiz_alacak.

    TYPES: BEGIN OF ty_kdv111,
             borclu                     TYPE ty_alici_kimlikli,
             fatura_ve_benzeri_belge    TYPE ty_fatura,
             degersiz_hale_gelen_alacak TYPE ty_degersiz_alacak,
           END OF ty_kdv111.
    TYPES ty_t_kdv111 TYPE STANDARD TABLE OF ty_kdv111 WITH EMPTY KEY.

    TYPES: BEGIN OF ty_tam_ve_kismi_istisna,
             istisna_turu                 TYPE string,
             bolge                        TYPE string,
             belge_no                     TYPE string,
             teslim_bedeli                TYPE string,
             tabi_oldugu_oran             TYPE decfloat34,
             belge_sahibi_vergi_kimlik_no TYPE string,
             yuklenilen_kdv               TYPE string,
           END OF ty_tam_ve_kismi_istisna.
    TYPES ty_t_tam_ve_kismi_istisna TYPE STANDARD TABLE OF ty_tam_ve_kismi_istisna WITH EMPTY KEY.

    TYPES: BEGIN OF ty_istisna_belgesi,
             ulusal_guvenlik_kurulusu TYPE string,
             verilis_tarihi           TYPE string,
             verilis_sayisi           TYPE string,
             onay_tarihi              TYPE string,
             onay_sayisi              TYPE string,
           END OF ty_istisna_belgesi.

    TYPES: BEGIN OF ty_alici_firma,
             unvan           TYPE string,
             vergi_kimlik_no TYPE string,
           END OF ty_alici_firma.

    TYPES: BEGIN OF ty_mal_ve_hizmet,
             sira_no     TYPE string,
             cins        TYPE string,
             olcu_birimi TYPE string,
             miktar      TYPE decfloat34,
           END OF ty_mal_ve_hizmet.

    TYPES: BEGIN OF ty_fatura_bedel,
             tur          TYPE string,
             tarih        TYPE string,
             seri_sira_no TYPE string,
             bedel        TYPE string,
           END OF ty_fatura_bedel.

    TYPES: BEGIN OF ty_kdv13f,
             istisna_belgesi TYPE ty_istisna_belgesi,
             alici_firma     TYPE ty_alici_firma,
             mal_ve_hizmet   TYPE ty_mal_ve_hizmet,
             fatura          TYPE ty_fatura_bedel,
           END OF ty_kdv13f.
    TYPES ty_t_kdv13f TYPE STANDARD TABLE OF ty_kdv13f WITH EMPTY KEY.

    TYPES: BEGIN OF ty_tasinmaz,
             il_ilce_kodu               TYPE string,
             nitelik                    TYPE string,
             ada                        TYPE string,
             parsel                     TYPE string,
             ulusal_adres_veritabani_no TYPE string,
             zemin_sistem_no            TYPE string,
           END OF ty_tasinmaz.

    TYPES: BEGIN OF ty_satis_faturasi,
             tur          TYPE string,
             tarih        TYPE string,
             seri_sira_no TYPE string,
             tutar        TYPE string,
           END OF ty_satis_faturasi.

    TYPES: BEGIN OF ty_kdv13i_alici,
             kimlik                         TYPE ty_alici_kimlik,
             ad_soyad_unvan                 TYPE string,
             uyruk_kodu                     TYPE string,
             calisma_oturma_izin_bulunan    TYPE string,
             kanuni_is_merkezi_izin_bulunan TYPE string,
             vergi_dairesi                  TYPE ty_vergi_dairesi,
           END OF ty_kdv13i_alici.

    TYPES: BEGIN OF ty_kdv13i,
             alici          TYPE ty_kdv13i_alici,
             tasinmaz       TYPE ty_tasinmaz,
             satis_faturasi TYPE ty_satis_faturasi,
             yuklenilen_kdv TYPE string,
           END OF ty_kdv13i.
    TYPES ty_t_kdv13i TYPE STANDARD TABLE OF ty_kdv13i WITH EMPTY KEY.

    TYPES: BEGIN OF ty_telefon_kimlikli_kisi,
             ad_soyad_unvan TYPE string,
             kimlik         TYPE ty_alici_kimlik,
           END OF ty_telefon_kimlikli_kisi.

    TYPES: BEGIN OF ty_alis_belgesi,
             tur         TYPE string,
             tarih       TYPE string,
             sira        TYPE string,
             alis_bedeli TYPE string,
             odenen_kdv  TYPE string,
             alici       TYPE ty_telefon_kimlikli_kisi,
           END OF ty_alis_belgesi.

    TYPES: BEGIN OF ty_satis_belgesi,
             tur    TYPE string,
             tarih  TYPE string,
             sira   TYPE string,
             satici TYPE ty_telefon_kimlikli_kisi,
           END OF ty_satis_belgesi.

    TYPES: BEGIN OF ty_yenilenmis_cep_telefonu,
             marka         TYPE string,
             model         TYPE string,
             imei          TYPE string,
             satis_bedeli  TYPE string,
             alis_belgesi  TYPE ty_alis_belgesi,
             satis_belgesi TYPE ty_satis_belgesi,
           END OF ty_yenilenmis_cep_telefonu.
    TYPES ty_t_yenilenmis_cep_telefonu TYPE STANDARD TABLE OF ty_yenilenmis_cep_telefonu WITH EMPTY KEY.

    TYPES: BEGIN OF ty_tek_gelistirme_bolgesi,
             il_ilce_kodu         TYPE string,
             baslangic_tarihi     TYPE string,
             belge_no             TYPE string,
             teslim_hizmet_bedeli TYPE string,
             yuklenilen_kdv       TYPE string,
           END OF ty_tek_gelistirme_bolgesi.
    TYPES ty_t_tek_gelistirme_bolgesi TYPE STANDARD TABLE OF ty_tek_gelistirme_bolgesi WITH EMPTY KEY.

    TYPES: BEGIN OF ty_thk_katilma_pay,
             satilan_bilet_adedi TYPE i,
           END OF ty_thk_katilma_pay.
    TYPES ty_t_thk_katilma_pay TYPE STANDARD TABLE OF ty_thk_katilma_pay WITH EMPTY KEY.

    TYPES: BEGIN OF ty_yatirim_tesvik_belgesi,
             tarih   TYPE string,
             seri_no TYPE string,
             sayi    TYPE int8,
           END OF ty_yatirim_tesvik_belgesi.

    TYPES: BEGIN OF ty_satilan_mal,
             cins            TYPE string,
             olcu_birim_kodu TYPE string,
             sira_no         TYPE i,
             miktar          TYPE decfloat34,
             tutar           TYPE string,
           END OF ty_satilan_mal.

    TYPES: BEGIN OF ty_yatirim_tesvik_kdv,
             alici                  TYPE ty_kdv13i_alici,
             yatirim_tesvik_belgesi TYPE ty_yatirim_tesvik_belgesi,
             satilan_mal            TYPE ty_satilan_mal,
             satis_faturasi         TYPE ty_fatura,
           END OF ty_yatirim_tesvik_kdv.
    TYPES ty_t_yatirim_tesvik_kdv TYPE STANDARD TABLE OF ty_yatirim_tesvik_kdv WITH EMPTY KEY.

    TYPES: BEGIN OF ty_sorumlu_sifatiyla_od_kdv,
             odeme_turu    TYPE string,
             kdv_tutari    TYPE string,
             donem         TYPE string,
             odeme_tarihi  TYPE string,
             belge_no      TYPE string,
             iade_dosya_no TYPE string,
           END OF ty_sorumlu_sifatiyla_od_kdv.
    TYPES tt_sorumlu_sifatiyla_od_kdv TYPE STANDARD TABLE OF ty_sorumlu_sifatiyla_od_kdv WITH EMPTY KEY.

    TYPES: BEGIN OF ty_devreden_kdvden_cik_fatura,
             kimlik          TYPE ty_alici_kimlik,
             donem           TYPE ty_donem,
             kdv_haric_tutar TYPE string,
             kdv_tutari      TYPE string,
           END OF ty_devreden_kdvden_cik_fatura.
    TYPES tt_devreden_kdvden_cik_fatura TYPE STANDARD TABLE OF ty_devreden_kdvden_cik_fatura WITH EMPTY KEY.

    TYPES: BEGIN OF ty_ekler,
             kismi_tevkifat                 TYPE ty_t_kismi_tevkifat,
             istege_bagli_tam_tevkifat      TYPE ty_t_istege_bagli_tam_tevkifat,
             kdv107                         TYPE ty_t_kdv107,
             kdv111                         TYPE ty_t_kdv111,
             tam_ve_kismi_istisna           TYPE ty_t_tam_ve_kismi_istisna,
             kdv13f                         TYPE ty_t_kdv13f,
             kdv13i                         TYPE ty_t_kdv13i,
             yenilenmis_cep_telefonu        TYPE ty_t_yenilenmis_cep_telefonu,
             teknoloji_gelistirme_bolgeleri TYPE ty_t_tek_gelistirme_bolgesi,
             thk_katilma_payi               TYPE ty_t_thk_katilma_pay,
             yatirim_tesvik_belgesi_kap_kdv TYPE ty_t_yatirim_tesvik_kdv,
             sorumlu_sifatiyla_odenen_kdv   TYPE tt_sorumlu_sifatiyla_od_kdv,
             devreden_kdvden_cik_fatura     TYPE tt_devreden_kdvden_cik_fatura,
           END OF ty_ekler.

    "-------------------- Indirimler --------------------
    TYPES: BEGIN OF ty_indirilecek_kdv,
             degisiklik_nedeni     TYPE string,
             devrolunan_sirket_vkn TYPE string,
             aciklama              TYPE string,
             kdv_tutari            TYPE string,
           END OF ty_indirilecek_kdv.
    TYPES ty_t_indirilecek_kdv TYPE STANDARD TABLE OF ty_indirilecek_kdv WITH EMPTY KEY.

    TYPES: BEGIN OF ty_diger_indirim,
             indirim_turu           TYPE string,
             indirilecek_kdv_tutari TYPE string,
           END OF ty_diger_indirim.
    TYPES ty_t_diger_indirim TYPE STANDARD TABLE OF ty_diger_indirim WITH EMPTY KEY.

    TYPES: BEGIN OF ty_indirilecek_kdv_dagilimi,
             indirim_turu TYPE string,
             kdv_orani    TYPE decfloat34,
             kdv_tutari   TYPE string,
           END OF ty_indirilecek_kdv_dagilimi.
    TYPES ty_t_indirilecek_kdv_dagilimi TYPE STANDARD TABLE OF ty_indirilecek_kdv_dagilimi WITH EMPTY KEY.

    TYPES: BEGIN OF ty_indirimler,
             indirilecek_kdv          TYPE ty_t_indirilecek_kdv,
             diger_indirimler         TYPE ty_t_diger_indirim,
             indirilecek_kdv_dagilimi TYPE ty_t_indirilecek_kdv_dagilimi,
           END OF ty_indirimler.

    "-------------------- Istisnalar --------------------
    TYPES: BEGIN OF ty_kismi_istisna,
             istisna_turu            TYPE string,
             teslim_ve_hizmet_tutari TYPE string,
             yuklenilen_kdv          TYPE string,
           END OF ty_kismi_istisna.
    TYPES ty_t_kismi_istisna TYPE STANDARD TABLE OF ty_kismi_istisna WITH EMPTY KEY.

    TYPES: BEGIN OF ty_tam_istisna,
             istisna_turu            TYPE string,
             teslim_ve_hizmet_tutari TYPE string,
             mal_bedeli              TYPE string,
             yuklenilen_kdv          TYPE string,
           END OF ty_tam_istisna.
    TYPES ty_t_tam_istisna TYPE STANDARD TABLE OF ty_tam_istisna WITH EMPTY KEY.

    TYPES: BEGIN OF ty_iade_islemi,
             islem_turu              TYPE string,
             teslim_ve_hizmet_tutari TYPE string,
             iadeye_konu_olan_kdv    TYPE string,
           END OF ty_iade_islemi.
    TYPES ty_t_iade_islemi TYPE STANDARD TABLE OF ty_iade_islemi WITH EMPTY KEY.

    TYPES: BEGIN OF ty_kismi_tevkifat_iade,
             islem_turu           TYPE string,
             iadeye_konu_olan_kdv TYPE string,
           END OF ty_kismi_tevkifat_iade.
    TYPES ty_t_kismi_tevkifat_iade TYPE STANDARD TABLE OF ty_kismi_tevkifat_iade WITH EMPTY KEY.

    TYPES: BEGIN OF ty_istisnalar,
             kismi_istisna             TYPE ty_t_kismi_istisna,
             tam_istisna               TYPE ty_t_tam_istisna,
             kismi_tevkifat            TYPE ty_t_kismi_tevkifat_iade,
             istege_bagli_tam_tevkifat TYPE ty_t_iade_islemi,
             diger_iade_hakki          TYPE ty_t_iade_islemi,
           END OF ty_istisnalar.

    "-------------------- Ihrac kaydiyla teslimler --------------------
    TYPES: BEGIN OF ty_ihrac_kaydiyla_bildirim,
             islem_turu    TYPE string,
             teslim_bedeli TYPE string,
             kdv_orani     TYPE decfloat34,
           END OF ty_ihrac_kaydiyla_bildirim.
    TYPES ty_t_ihrac_kaydiyla_bildirim TYPE STANDARD TABLE OF ty_ihrac_kaydiyla_bildirim WITH EMPTY KEY.

    TYPES: BEGIN OF ty_ihrac_kaydiyla_teslimler,
             ihrac_kaydiyla_tesl_ait_bild   TYPE ty_t_ihrac_kaydiyla_bildirim,
             yuklenilen_kdv                 TYPE string,
             kdv_odenmeksizin_tmn_ed_mal_bd TYPE string,
           END OF ty_ihrac_kaydiyla_teslimler.

    "-------------------- Matrah --------------------
    TYPES: BEGIN OF ty_tevkifat_uygulanmayan,
             islem_turu TYPE string,
             matrah     TYPE string,
             kdv_orani  TYPE decfloat34,
           END OF ty_tevkifat_uygulanmayan.
    TYPES ty_t_tevkifat_uygulanmayan TYPE STANDARD TABLE OF ty_tevkifat_uygulanmayan WITH EMPTY KEY.

    TYPES: BEGIN OF ty_ozel_matrah,
             islem_turu                  TYPE string,
             islem_bedeli                TYPE string,
             matrahtan_dusulecek_tutar   TYPE string,
             kdv_orani                   TYPE decfloat34,
             matraha_dahil_olmayan_bedel TYPE string,
           END OF ty_ozel_matrah.
    TYPES ty_t_ozel_matrah TYPE STANDARD TABLE OF ty_ozel_matrah WITH EMPTY KEY.

    TYPES: BEGIN OF ty_yapilandirma_kapsami,
             matrah    TYPE string,
             kdv_orani TYPE decfloat34,
           END OF ty_yapilandirma_kapsami.
    TYPES ty_t_yapilandirma_kapsami TYPE STANDARD TABLE OF ty_yapilandirma_kapsami WITH EMPTY KEY.

    TYPES: BEGIN OF ty_diger_islem,
             islem_turu TYPE string,
             matrah     TYPE string,
             vergi      TYPE string,
             aciklama   TYPE string,
           END OF ty_diger_islem.
    TYPES ty_t_diger_islem TYPE STANDARD TABLE OF ty_diger_islem WITH EMPTY KEY.

    TYPES: BEGIN OF ty_matrah,
             tevkifat_uygulanmayan          TYPE ty_t_tevkifat_uygulanmayan,
             ozel_matrah                    TYPE ty_t_ozel_matrah,
             kdv_yap_kanunu_kapsami         TYPE ty_t_yapilandirma_kapsami,
             kdv_yap_kanunu_kapsami_odm_yon TYPE string,
             diger_islemler                 TYPE ty_t_diger_islem,
           END OF ty_matrah.

    "-------------------- Sonuc hesaplari ve root --------------------
    TYPES: BEGIN OF ty_sonuc_hesaplari,
             kk_ile_tahsil_edilen_bedel TYPE string,
             ihtirazi_kayit_aciklama    TYPE string,
             duzeltme_aciklama          TYPE string,
           END OF ty_sonuc_hesaplari.

    TYPES: BEGIN OF ty_kdv1_json,
             idari_bilgiler           TYPE ty_idari_bilgiler,
             sifat                    TYPE ty_sifat,
             duzenleyen               TYPE ty_duzenleyen,
             ekler                    TYPE ty_ekler,
             indirimler               TYPE ty_indirimler,
             istisnalar               TYPE ty_istisnalar,
             ihrac_kaydiyla_teslimler TYPE ty_ihrac_kaydiyla_teslimler,
             matrah                   TYPE ty_matrah,
             sonuc_hesaplari          TYPE ty_sonuc_hesaplari,
             duzeltme_mi              TYPE abap_bool,
           END OF ty_kdv1_json.
    TYPES : BEGIN OF ty_einvoice_type,
              companycode         TYPE bukrs,
              accountingdocument  TYPE belnr_d,
              fiscalyear          TYPE gjahr,
              documentreferenceid TYPE xblnr,
              einvoice_type       TYPE ytax_e_invoice_type,
            END OF ty_einvoice_type.
    TYPES tt_einvoice_type TYPE TABLE OF ty_einvoice_type.

*KDV1 beyanname toplu cevap
    TYPES:
      BEGIN OF ty_kdv1_message,
        message            TYPE string,
        message_type       TYPE string,
        message_identifier TYPE string,
        message_code       TYPE string,
      END OF ty_kdv1_message,

      tt_kdv1_message TYPE STANDARD TABLE OF ty_kdv1_message
        WITH EMPTY KEY,

      BEGIN OF ty_kdv1_messages,
        success_messages TYPE tt_kdv1_message,
        error_messages   TYPE tt_kdv1_message,
        warning_messages TYPE tt_kdv1_message,
        info_messages    TYPE tt_kdv1_message,
      END OF ty_kdv1_messages,

      BEGIN OF ty_kdv1_donem,
        tip TYPE string,
        yil TYPE i,
        ay  TYPE string,
      END OF ty_kdv1_donem,

      BEGIN OF ty_kdv1_vergi_dairesi,
        ad      TYPE string,
        kod     TYPE string,
        orgo_id TYPE string,
      END OF ty_kdv1_vergi_dairesi,

      BEGIN OF ty_kdv1_response_data,
        beyanname_versiyonu     TYPE string,
        id                      TYPE string,
        beyanname_oid           TYPE string,
        beyanname_versiyon      TYPE i,
        donem                   TYPE ty_kdv1_donem,
        durum                   TYPE string,
        vergi_dairesi           TYPE ty_kdv1_vergi_dairesi,
        duzeltme_beyannamesi_mi TYPE abap_bool,
        duzeltme_aciklama       TYPE string,
        ihtirazi_kayit_aciklama TYPE string,
        onay_tarihi             TYPE string,
        evrak_ile_iliskili_mi   TYPE abap_bool,
        olusturma_tarihi        TYPE string,
        guncellenme_tarihi      TYPE string,
      END OF ty_kdv1_response_data,

      BEGIN OF ty_kdv1_toplu_response,
        data     TYPE ty_kdv1_response_data,
        messages TYPE ty_kdv1_messages,
        trace_id TYPE string,
      END OF ty_kdv1_toplu_response,

      BEGIN OF ty_kdv1_create_response,
        data     TYPE ty_kdv1_response_data,
        messages TYPE ty_kdv1_messages,
        trace_id TYPE string,
      END OF ty_kdv1_create_response,
      BEGIN OF ty_kdv1_onay_data,
        beyanname_id   TYPE string,
        odenecek_tutar TYPE string,
      END OF ty_kdv1_onay_data,
      BEGIN OF ty_kdv1_onay_response,
        data     TYPE ty_kdv1_onay_data,
        messages TYPE ty_kdv1_messages,
        trace_id TYPE string,
      END OF ty_kdv1_onay_response.
    TYPES:
      BEGIN OF http_status,
        code   TYPE i,
        reason TYPE string,
      END OF http_status .
***************************

    DATA ms_json TYPE ty_kdv1_json.
    DATA mv_companycode TYPE bukrs.
    DATA mv_fiscalyear TYPE gjahr.
    DATA mv_fiscalperiod TYPE monat.
    DATA ms_company_parameters TYPE ytax_t_com_param.
    DATA mt_report_parameters TYPE TABLE OF ytax_t_rep_param.
    DATA mv_log_uuid TYPE sysuuid_x16.
    DATA mo_log TYPE REF TO ycl_tax_save_log.
    DATA mv_datefield TYPE ytax_t_rep_param-value.
    CLASS-METHODS factory IMPORTING iv_companycode   TYPE bukrs
                                    iv_fiscalyear    TYPE gjahr
                                    iv_fiscalperiod  TYPE monat
                          RETURNING VALUE(ro_object) TYPE REF TO ycl_tax_kdv1.
    CLASS-METHODS fill_service_message IMPORTING is_messages TYPE ty_kdv1_create_response-messages
                                                 iv_step     TYPE string
                                       CHANGING  ct_messages TYPE ytax_tt_kdv1_service_message.
    METHODS get_documents EXPORTING et_documents      TYPE ytax_tt_kdv1_document
                                    et_documents_item TYPE ytax_tt_kdv1_document_item.
    METHODS create_hierarchy IMPORTING it_documents      TYPE ytax_tt_kdv1_document
                                       it_documents_item TYPE ytax_tt_kdv1_document_item
                             EXPORTING et_report_tree    TYPE ytax_tt_kdv1_report
                                       et_report_detail  TYPE ytax_tt_kdv1_report_detail.
    METHODS constructor
      IMPORTING
        iv_companycode  TYPE bukrs
        iv_fiscalyear   TYPE gjahr
        iv_fiscalperiod TYPE monat.
    METHODS fill_beyanname_toplu_json IMPORTING it_report_tree   TYPE ytax_tt_kdv1_report
                                                it_report_detail TYPE ytax_tt_kdv1_report_detail
                                      RETURNING VALUE(rs_json)   TYPE ty_kdv1_json.
    METHODS beyanname_toplu IMPORTING iv_json TYPE string EXPORTING es_response    TYPE ty_kdv1_create_response
                                                                    es_http_status TYPE http_status.
    METHODS beyanname_olustur EXPORTING es_response    TYPE ty_kdv1_create_response
                                        es_http_status TYPE http_status.
    METHODS beyanname_onay IMPORTING iv_json TYPE string EXPORTING es_response    TYPE ty_kdv1_onay_response
                                                                   es_http_status TYPE http_status.