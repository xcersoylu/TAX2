  METHOD matrah.
    DATA(lt_report_tree) = it_report_tree.
    DELETE lt_report_tree WHERE level1 <> '05'.
    LOOP AT lt_report_tree INTO DATA(ls_report_tree) WHERE level3 IS NOT INITIAL.
      CASE ls_report_tree-level2.
        WHEN '0501'."tevkifat_uygulanmayan "TODO burada vergi oranı bazında collect etmek lazım
          DATA(lv_matrah) = ls_report_tree-taxbaseamountincocodecrcy.
          IF ls_report_tree-taxratio > 0.
            lv_matrah = ls_report_tree-taxamountincocodecrcy * 100 / ls_report_tree-taxratio.
          ENDIF.
          APPEND VALUE #( islem_turu = ls_report_tree-level3
                          matrah = lv_matrah "ls_report_tree-taxbaseamountincocodecrcy
                          kdv_orani = ls_report_tree-taxratio / 100
                          ) TO cs_json-matrah-tevkifat_uygulanmayan.
        WHEN '0502'."özel matrah "TODO level3 uyarlamasına bildirim türü diye bi alan aç. KDV_HESAPLAMAKSIZIN ise sadece matraha_dahil... alanını doldur
          APPEND VALUE #( islem_turu = ls_report_tree-level3
                          islem_bedeli = COND #( WHEN ls_report_tree-notificationtype IS INITIAL THEN
                                                ls_report_tree-taxbaseamountincocodecrcy + ls_report_tree-taxamountincocodecrcy ELSE '' )
*                          matrahtan_dusulecek_tutar = COND #( WHEN ls_report_tree-notificationtype IS INITIAL THEN
*                                                            ls_report_tree-taxbaseamountincocodecrcy + ls_report_tree-taxamountincocodecrcy ELSE '' )
                          kdv_orani = COND #( WHEN ls_report_tree-notificationtype IS INITIAL THEN ls_report_tree-taxratio / 100 ELSE '' )
                          matraha_dahil_olmayan_bedel = COND #( WHEN ls_report_tree-notificationtype IS INITIAL THEN '' ELSE ls_report_tree-taxbaseamountincocodecrcy )
                          ) TO cs_json-matrah-ozel_matrah.
        WHEN '0503'."kdvYapilandirmaKanunuKapsami
          APPEND VALUE #( matrah = ls_report_tree-taxbaseamountincocodecrcy
                          kdv_orani = ls_report_tree-taxratio / 100
                          ) TO cs_json-matrah-kdv_yap_kanunu_kapsami.
        WHEN '0504'."kdvYapilandirmaKanunuKapsamiOdemeYontemi "şuan yapılmayacak
          "UC_ESIT_TAKSIT"
          "DEFATEN"
          "sümeyye ?
        WHEN '0505'."digerIslemler
          APPEND VALUE #( islem_turu = ls_report_tree-level3
                          matrah = ls_report_tree-taxbaseamountincocodecrcy
                          vergi = ls_report_tree-taxamountincocodecrcy
                          aciklama = ''
                          ) TO cs_json-matrah-diger_islemler.
      ENDCASE.
    ENDLOOP.
  ENDMETHOD.