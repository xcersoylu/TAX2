  METHOD fill_beyanname_toplu_json.
    CLEAR ms_json.
    ms_json-idari_bilgiler = VALUE #( donem = VALUE #( tip = 'AYLIK' yil = mv_fiscalyear ay = get_month( mv_fiscalperiod ) )
                                      vergi_dairesi = VALUE #( kod = ms_company_parameters-taxoffice )
                                    ).
    ms_json-sifat = VALUE #( tip = COND #( WHEN ms_company_parameters-titletype = '1' THEN 'MUKELLEF'
                                           WHEN ms_company_parameters-titletype = '2' THEN 'KANUNI_TEMSILCI' )
                             ad_soyad_unvan = COND #( WHEN ms_company_parameters-titletype = '1' THEN
                                                      |{ ms_company_parameters-mname } { ms_company_parameters-msurname }|
                                                      WHEN ms_company_parameters-titletype = '2' THEN
                                                      |{ ms_company_parameters-ktname } { ms_company_parameters-ktsurname }| )
                             tckn = COND #( WHEN ms_company_parameters-titletype = '1' THEN ms_company_parameters-mtckn
                                                      WHEN ms_company_parameters-titletype = '2' THEN ms_company_parameters-kttckn )
                             vkn = COND #( WHEN ms_company_parameters-titletype = '1' THEN ms_company_parameters-mvkn
                                                      WHEN ms_company_parameters-titletype = '2' THEN ms_company_parameters-ktvkn )
                             eposta = COND #( WHEN ms_company_parameters-titletype = '1' THEN ms_company_parameters-memail
                                                      WHEN ms_company_parameters-titletype = '2' THEN ms_company_parameters-ktemail )
                             telefon = COND #( WHEN ms_company_parameters-titletype = '1' THEN ms_company_parameters-mphone
                                                      WHEN ms_company_parameters-titletype = '2' THEN ms_company_parameters-ktphone )
                                                      ).
    ms_json-duzenleyen = VALUE #( tckn = ms_company_parameters-dtckn
                                  vkn = ms_company_parameters-dvkn
                                  ad_soyad_unvan = |{ ms_company_parameters-dname } { ms_company_parameters-dsurname }|
                                  eposta = ms_company_parameters-demail
                                  telefon = ms_company_parameters-dphone ).
    ms_json-duzeltme_mi = abap_false.
    ekler(
      EXPORTING
        it_report_tree   = it_report_tree
        it_report_detail = it_report_detail
      CHANGING
        cs_json          = ms_json
    ).

    indirimler(
      EXPORTING
        it_report_tree   = it_report_tree
        it_report_detail = it_report_detail
      CHANGING
        cs_json          = ms_json
    ).
    istisnalar(
      EXPORTING
        it_report_tree   = it_report_tree
        it_report_detail = it_report_detail
      CHANGING
        cs_json          = ms_json
    ).
    ihrac_kaydiyla_teslimler(
      EXPORTING
        it_report_tree   = it_report_tree
        it_report_detail = it_report_detail
      CHANGING
        cs_json          = ms_json
    ).
    matrah(
      EXPORTING
        it_report_tree   = it_report_tree
        it_report_detail = it_report_detail
      CHANGING
        cs_json          = ms_json
    ).
    sonuc_hesaplari(
      EXPORTING
        it_report_tree   = it_report_tree
        it_report_detail = it_report_detail
      CHANGING
        cs_json          = ms_json
    ).

    trim_amount_fields(
      CHANGING
        cs_data = ms_json
    ).

    rs_json = ms_json.
  ENDMETHOD.