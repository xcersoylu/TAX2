  METHOD istisnalar.
    DATA(lt_report_tree) = it_report_tree.
    DELETE lt_report_tree WHERE level1 <> '03'.
    LOOP AT lt_report_tree INTO DATA(ls_report_tree) WHERE level3 IS NOT INITIAL.
      CASE ls_report_tree-level2.
        WHEN '0301'."kısmi istisna
          APPEND VALUE #( istisna_turu = ls_report_tree-level3
                          teslim_ve_hizmet_tutari = ls_report_tree-taxamountincocodecrcy + ls_report_tree-taxbaseamountincocodecrcy
                          yuklenilen_kdv = ls_report_tree-taxamountincocodecrcy ) TO cs_json-istisnalar-kismi_istisna.
        WHEN '0302'."tam istisna
          APPEND VALUE #( istisna_turu = ls_report_tree-level3
                          teslim_ve_hizmet_tutari = ls_report_tree-taxamountincocodecrcy + ls_report_tree-taxbaseamountincocodecrcy
                          mal_bedeli = ls_report_tree-taxbaseamountincocodecrcy
                          yuklenilen_kdv = ls_report_tree-taxamountincocodecrcy ) TO cs_json-istisnalar-tam_istisna.
        WHEN '0303'."kısmi tevkifat
          APPEND VALUE #( islem_turu = ls_report_tree-level3
                          iadeye_konu_olan_kdv = ls_report_tree-taxamountincocodecrcy ) TO cs_json-istisnalar-kismi_tevkifat.
        WHEN '0304'."isteğe bağlı tam tevkifat
          APPEND VALUE #( islem_turu = ls_report_tree-level3
                          teslim_ve_hizmet_tutari = ls_report_tree-taxamountincocodecrcy + ls_report_tree-taxbaseamountincocodecrcy
                          iadeye_konu_olan_kdv = ls_report_tree-taxamountincocodecrcy ) TO cs_json-istisnalar-istege_bagli_tam_tevkifat.
        WHEN '0305'."diğer iade hakkı
          APPEND VALUE #( islem_turu = ls_report_tree-level3
                          teslim_ve_hizmet_tutari = ls_report_tree-taxamountincocodecrcy + ls_report_tree-taxbaseamountincocodecrcy
                          iadeye_konu_olan_kdv = ls_report_tree-taxamountincocodecrcy ) TO cs_json-istisnalar-diger_iade_hakki.
      ENDCASE.
    ENDLOOP.
  ENDMETHOD.