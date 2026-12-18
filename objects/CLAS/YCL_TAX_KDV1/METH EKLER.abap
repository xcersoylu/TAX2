  METHOD ekler.
    DATA lt_invoicetype TYPE tt_einvoice_type.
    FIELD-SYMBOLS <ls_kdv107> TYPE ty_kdv107.

    DATA(lt_report_detail) = it_report_detail.
    DATA(lt_report_tree) = it_report_tree.
    DATA(lt_withholding) = it_report_detail.

    DELETE lt_report_tree WHERE level1 <> '01'.
    DELETE lt_report_detail WHERE level1 <> '01'.

    DELETE lt_withholding WHERE level2 <> '0101'.
    SELECT i_journalentryitem~companycode,
           i_journalentryitem~accountingdocument,
           i_journalentryitem~fiscalyear,
           CASE WHEN i_journalentryitem~financialaccounttype = 'K' THEN i_journalentryitem~supplier
                WHEN i_journalentryitem~financialaccounttype = 'D' THEN i_journalentryitem~customer
           END AS businesspartner,
           CASE WHEN i_journalentryitem~financialaccounttype = 'K' THEN i_supplier~businesspartnername1
                WHEN i_journalentryitem~financialaccounttype = 'D' THEN i_customer~businesspartnername1
           END AS businesspartnername,
*           CASE WHEN i_journalentryitem~financialaccounttype = 'K' THEN i_supplier~taxnumber2
*                WHEN i_journalentryitem~financialaccounttype = 'D' THEN i_customer~taxnumber2
*           END AS taxnumber,
       CASE
         WHEN i_journalentryitem~financialaccounttype = 'K' THEN
           CASE
             WHEN i_supplier~taxnumber2 <> @space
               THEN i_supplier~taxnumber2
             WHEN supplier_tax~bptaxlongnumber <> @space
               THEN supplier_tax~bptaxlongnumber
             ELSE supplier_tax~bptaxnumber
           END

         WHEN i_journalentryitem~financialaccounttype = 'D' THEN
           CASE
             WHEN i_customer~taxnumber2 <> @space
               THEN i_customer~taxnumber2
             WHEN customer_tax~bptaxlongnumber <> @space
               THEN customer_tax~bptaxlongnumber
             ELSE customer_tax~bptaxnumber
           END
       END AS taxnumber,
           i_journalentry~documentreferenceid
    FROM @lt_withholding AS withholding INNER JOIN i_journalentryitem ON i_journalentryitem~companycode = withholding~companycode
                                                                     AND i_journalentryitem~accountingdocument = withholding~accountingdocument
                                                                     AND i_journalentryitem~fiscalyear = withholding~fiscalyear
                                        INNER JOIN i_journalentry     ON i_journalentry~companycode = withholding~companycode
                                                                     AND i_journalentry~accountingdocument = withholding~accountingdocument
                                                                     AND i_journalentry~fiscalyear = withholding~fiscalyear
                                        LEFT OUTER JOIN i_supplier ON i_supplier~supplier = i_journalentryitem~supplier
                                                                  AND i_journalentryitem~financialaccounttype = 'K'
                                        LEFT OUTER JOIN i_customer ON i_customer~customer = i_journalentryitem~customer
                                                                  AND i_journalentryitem~financialaccounttype = 'D'
                                        LEFT OUTER JOIN i_businesspartnertaxnumber AS supplier_tax
                                                     ON supplier_tax~businesspartner = i_journalentryitem~supplier
                                                    AND supplier_tax~bptaxtype = '9TR3'

                                        LEFT OUTER JOIN i_businesspartnertaxnumber AS customer_tax
                                                     ON customer_tax~businesspartner = i_journalentryitem~customer
                                                    AND customer_tax~bptaxtype = '9TR3'
    WHERE i_journalentryitem~financialaccounttype IN ( 'D','K' )
    ORDER BY i_journalentryitem~companycode ,
             i_journalentryitem~accountingdocument,
             i_journalentryitem~fiscalyear
    INTO TABLE @DATA(lt_ekler).
    lt_invoicetype = CORRESPONDING #( lt_ekler ).
    get_einvoice_type(
      CHANGING
        ct_invoicetype = lt_invoicetype
    ).
    LOOP AT lt_report_tree INTO DATA(ls_report_tree) WHERE level3 IS NOT INITIAL.
      CASE ls_report_tree-level2.
        WHEN '0101'. "kısmi tevkifat.
          LOOP AT lt_report_detail INTO DATA(ls_report_detail) WHERE level1 = ls_report_tree-level1
                                                                 AND level2 = ls_report_tree-level2
                                                                 AND level3 = ls_report_tree-level3.
            READ TABLE lt_ekler INTO DATA(ls_ekler) WITH KEY companycode = ls_report_detail-companycode
                                                             accountingdocument = ls_report_detail-accountingdocument
                                                             fiscalyear = ls_report_detail-fiscalyear BINARY SEARCH.
            READ TABLE lt_invoicetype INTO DATA(ls_invoicetype) WITH KEY companycode = ls_report_detail-companycode
                                                                         accountingdocument = ls_report_detail-accountingdocument
                                                                         fiscalyear = ls_report_detail-fiscalyear BINARY SEARCH.
            APPEND VALUE #( islem_turu              = ls_report_detail-level3
                            alici                   = VALUE #( tc_kimlik_no = COND #( WHEN get_kimlik_turu( CONV #( ls_ekler-taxnumber ) ) = 'TC_KIMLIK_NO' THEN ls_ekler-taxnumber )
                                                               vergi_kimlik_no = COND #( WHEN get_kimlik_turu( CONV #( ls_ekler-taxnumber ) ) = 'VERGI_KIMLIK_NO' THEN ls_ekler-taxnumber )
                                                               adi_soyadi = ls_ekler-businesspartnername      )
                     fatura_ve_benzeri_belge = VALUE #(  tur = ls_invoicetype-einvoice_type
                                                         tarih = COND #( WHEN mv_datefield = 'POSTINGDATE' THEN |{ ls_report_detail-postingdate DATE = ISO }|
                                                                                                           ELSE |{ ls_report_detail-documentdate DATE = ISO }| )
                                                         seri_sira_no = ls_invoicetype-documentreferenceid )
                     kdv_haric_islem_tutari  = abs( ls_report_detail-taxbaseamountincocodecrcy )
                     kdv_orani               = ls_report_detail-taxcoderatio / 100
                     tevkifat_orani          = ls_report_detail-withholdingratio ) TO cs_json-ekler-kismi_tevkifat.
            CLEAR : ls_ekler , ls_invoicetype.
          ENDLOOP.
        WHEN '0102'. "isteğe bağlı tam tevkifat
          LOOP AT lt_report_detail INTO ls_report_detail WHERE level1 = ls_report_tree-level1
                                                                 AND level2 = ls_report_tree-level2
                                                                 AND level3 = ls_report_tree-level3.
            READ TABLE lt_ekler INTO ls_ekler WITH KEY companycode = ls_report_detail-companycode
                                                             accountingdocument = ls_report_detail-accountingdocument
                                                             fiscalyear = ls_report_detail-fiscalyear BINARY SEARCH.
            READ TABLE lt_invoicetype INTO ls_invoicetype WITH KEY companycode = ls_report_detail-companycode
                                                                         accountingdocument = ls_report_detail-accountingdocument
                                                                         fiscalyear = ls_report_detail-fiscalyear BINARY SEARCH.
            APPEND VALUE #( islem_turu              = ls_report_detail-level3
                            alici                   = VALUE #( tc_kimlik_no = COND #( WHEN get_kimlik_turu( CONV #( ls_ekler-taxnumber ) ) = 'TC_KIMLIK_NO' THEN ls_ekler-taxnumber )
                                                               vergi_kimlik_no = COND #( WHEN get_kimlik_turu( CONV #( ls_ekler-taxnumber ) ) = 'VERGI_KIMLIK_NO' THEN ls_ekler-taxnumber )
                                                               adi_soyadi = ls_ekler-businesspartnername      )
                     fatura_ve_benzeri_belge = VALUE #(  tur = ls_invoicetype-einvoice_type
                                                         tarih = COND #( WHEN mv_datefield = 'POSTINGDATE' THEN |{ ls_report_detail-postingdate DATE = ISO }|
                                                                                                           ELSE |{ ls_report_detail-documentdate DATE = ISO }| )
                                                         seri_sira_no = ls_invoicetype-documentreferenceid )
                     kdv_haric_islem_tutari  = abs( ls_report_detail-taxbaseamountincocodecrcy )
                     kdv_orani               = ls_report_detail-taxcoderatio / 100 ) TO cs_json-ekler-istege_bagli_tam_tevkifat.
            CLEAR : ls_ekler , ls_invoicetype.
          ENDLOOP.
        WHEN '0103'. "KDV 107
          APPEND VALUE #( duzenlenme_tarihi = VALUE #( duzenlenen_ay  = get_month( mv_fiscalperiod )
                                                       duzenlenen_yil = mv_fiscalyear )
                          faturalarin_toplam_kdv_tutari = ls_report_tree-taxamountincocodecrcy
                          indirim_konusu_yapilan_kdv_tut = ls_report_tree-taxamountincocodecrcy  ) TO cs_json-ekler-kdv107.
        WHEN '0104'. "KDV 111
          LOOP AT lt_report_detail INTO ls_report_detail WHERE level1 = ls_report_tree-level1
                                                                 AND level2 = ls_report_tree-level2
                                                                 AND level3 = ls_report_tree-level3.
            READ TABLE lt_ekler INTO ls_ekler WITH KEY companycode = ls_report_detail-companycode
                                                             accountingdocument = ls_report_detail-accountingdocument
                                                             fiscalyear = ls_report_detail-fiscalyear BINARY SEARCH.
            READ TABLE lt_invoicetype INTO ls_invoicetype WITH KEY companycode = ls_report_detail-companycode
                                                                         accountingdocument = ls_report_detail-accountingdocument
                                                                         fiscalyear = ls_report_detail-fiscalyear BINARY SEARCH.
            APPEND VALUE #( borclu = VALUE #( kimlik = VALUE #( kimlik_turu = get_kimlik_turu( CONV #( ls_ekler-taxnumber ) )
                                                                kimlik_no = ls_ekler-taxnumber )
                                              ad_soyad_unvan = ls_ekler-businesspartnername )
                     fatura_ve_benzeri_belge = VALUE #(  tur = ls_invoicetype-einvoice_type
                                                         tarih = COND #( WHEN mv_datefield = 'POSTINGDATE' THEN |{ ls_report_detail-postingdate DATE = ISO }|
                                                                                                           ELSE |{ ls_report_detail-documentdate DATE = ISO }| )
                                                         seri_sira_no = ls_invoicetype-documentreferenceid )
                     degersiz_hale_gelen_alacak = VALUE #( tutar = abs( ls_report_detail-taxbaseamountincocodecrcy )
                                                           kdv = abs( ls_report_detail-taxamountincocodecrcy )
                                                           tarih = COND #( WHEN mv_datefield = 'POSTINGDATE' THEN |{ ls_report_detail-postingdate DATE = ISO }|
                                                                                                           ELSE |{ ls_report_detail-documentdate DATE = ISO }| ) )
  ) TO cs_json-ekler-kdv111.
            CLEAR : ls_ekler , ls_invoicetype.
          ENDLOOP.
        WHEN '0105'. "Tam ve kısmi istisna "Şuan kullanılmıyor
        WHEN '0106'. "KDV 13/f "Şuan kullanılmıyor
        WHEN '0107'. "KDV 13/i "Şuan kullanılmıyor
        WHEN '0108'. "yenilenmiş cep telefonu "Şuan kullanılmıyor
        WHEN '0109'. "teknoloji geliştirme bölgeleri "Şuan kullanılmıyor
        WHEN '0110'. "THK katılma payı "Şuan kullanılmıyor
        WHEN '0111'. "yatırım teşvik belgesi kapsamındaki kdv "Şuan kullanılmıyor
        WHEN '0112'. "sorumlu sıfatıyla ödenen kdv
          APPEND VALUE #( odeme_turu = ls_report_tree-level3
                          kdv_tutari = ls_report_tree-taxamountincocodecrcy
                          donem = |{ mv_fiscalyear }{ mv_fiscalperiod }{ mv_fiscalyear }{ mv_fiscalperiod }|
                          odeme_tarihi = |{ cl_abap_context_info=>get_system_date( ) DATE = ISO }|
                          belge_no = '2026112403JpB0000116' "Sümeyye
                          iade_dosya_no = ''
                          ) TO cs_json-ekler-sorumlu_sifatiyla_odenen_kdv.
        WHEN '0113'. "devreden kdv den çıkarılan fatura "Şuan kullanılmıyor
      ENDCASE.
    ENDLOOP.
  ENDMETHOD.