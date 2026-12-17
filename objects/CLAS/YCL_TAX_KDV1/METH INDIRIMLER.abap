  METHOD indirimler.
    DATA(lt_report_tree) = it_report_tree.
    DELETE lt_report_tree WHERE level1 <> '02'.
    LOOP AT lt_report_tree INTO DATA(ls_report_tree) WHERE level3 IS NOT INITIAL.
      CASE ls_report_tree-level2.
        WHEN '0201'. "indirilecek kdv
          APPEND VALUE #( degisiklik_nedeni = ls_report_tree-level3
                          devrolunan_sirket_vkn = ''
                          aciklama = ''
                          kdv_tutari = ls_report_tree-taxamountincocodecrcy
                          ) TO cs_json-indirimler-indirilecek_kdv.
        WHEN '0202'. "diğer indirimler
          APPEND VALUE #( indirim_turu = ls_report_tree-level3
                          indirilecek_kdv_tutari = ls_report_tree-taxamountincocodecrcy ) TO cs_json-indirimler-diger_indirimler.
        WHEN '0203'. "indirilecek kdv dağılımı
          " girilen vergi göstergesinin orana göre collect edilecek.
          APPEND VALUE #( indirim_turu = ls_report_tree-level3
                          kdv_orani = ls_report_tree-taxratio / 100
                          kdv_tutari = ls_report_tree-taxamountincocodecrcy ) TO cs_json-indirimler-indirilecek_kdv_dagilimi.
      ENDCASE.
    ENDLOOP.
  ENDMETHOD.