  METHOD ekler.
    DATA(lt_report_detail) = it_report_detail.
    DATA(lt_report_tree) = it_report_tree.
    DELETE lt_report_tree WHERE level1 <> '01'.
    DELETE lt_report_detail WHERE level1 <> '01'.

    SELECT i_journalentryitem~companycode,
           i_journalentryitem~accountingdocument,
           i_journalentryitem~fiscalyear,
           CASE WHEN i_journalentryitem~financialaccounttype = 'K' THEN i_journalentryitem~supplier
           END AS businesspartner,
           CASE WHEN i_journalentryitem~financialaccounttype = 'K' THEN i_supplier~businesspartnername1
           END AS businesspartnername,
       CASE
         WHEN i_journalentryitem~financialaccounttype = 'K' THEN
           CASE
             WHEN i_supplier~taxnumber2 <> @space
               THEN i_supplier~taxnumber2
             WHEN supplier_tax~bptaxlongnumber <> @space
               THEN supplier_tax~bptaxlongnumber
             ELSE supplier_tax~bptaxnumber
           END
       END AS taxnumber
    FROM @lt_report_detail AS detail INNER JOIN i_journalentryitem ON i_journalentryitem~companycode = detail~companycode
                                                                     AND i_journalentryitem~accountingdocument = detail~accountingdocument
                                                                     AND i_journalentryitem~fiscalyear = detail~fiscalyear
                                        INNER JOIN i_journalentry     ON i_journalentry~companycode = detail~companycode
                                                                     AND i_journalentry~accountingdocument = detail~accountingdocument
                                                                     AND i_journalentry~fiscalyear = detail~fiscalyear
                                        LEFT OUTER JOIN i_supplier ON i_supplier~supplier = i_journalentryitem~supplier
                                                                  AND i_journalentryitem~financialaccounttype = 'K'
                                        LEFT OUTER JOIN i_businesspartnertaxnumber AS supplier_tax
                                                     ON supplier_tax~businesspartner = i_journalentryitem~supplier
                                                    AND supplier_tax~bptaxtype = '9TR3'
    WHERE i_journalentryitem~financialaccounttype = 'K'
    ORDER BY i_journalentryitem~companycode ,
             i_journalentryitem~accountingdocument,
             i_journalentryitem~fiscalyear
    INTO TABLE @DATA(lt_ekler).


    LOOP AT lt_report_tree INTO DATA(ls_report_tree) WHERE level3 IS NOT INITIAL.
      CASE ls_report_tree-level2.
        WHEN '0101'. "Tam Tevkifat Kapsamında İthalat

        WHEN '0102'. "İsteğe Bağlı Tam Tevkifat

        WHEN '0103'. "KDV Kesintisi Yapılanlara Ait Bildirim
          LOOP AT it_report_detail INTO DATA(ls_report_detail) WHERE level1 = ls_report_tree-level1
                                                                 AND level2 = ls_report_tree-level2
                                                                 AND level3 = ls_report_tree-level3.
            READ TABLE lt_ekler INTO DATA(ls_ekler) WITH KEY companycode = ls_report_detail-companycode
                                                             accountingdocument = ls_report_detail-accountingdocument
                                                             fiscalyear = ls_report_detail-fiscalyear BINARY SEARCH.
            APPEND VALUE #( islem_turu =  ls_report_detail-level3
                            odeme_turu = ls_report_detail-paymenttype
                            ad_soyad_unvan = ls_ekler-businesspartnername
                            tckn = COND #( WHEN get_kimlik_turu( CONV #( ls_ekler-taxnumber ) ) = 'TC_KIMLIK_NO' THEN ls_ekler-taxnumber )
                            vkn = COND #( WHEN get_kimlik_turu( CONV #( ls_ekler-taxnumber ) ) = 'VERGI_KIMLIK_NO' THEN ls_ekler-taxnumber )
                            kimlik_numarasi = ''
                            vergiye_tabi_matrah = ls_report_detail-taxbaseamountincocodecrcy
                            kdv_orani = ls_report_detail-taxcoderatio / 100
                            tevkifat_orani = ls_report_detail-withholdingratio ) TO cs_json-ekler-kdv_kesinti_bildirim.
          ENDLOOP.
      ENDCASE.
    ENDLOOP.
  ENDMETHOD.