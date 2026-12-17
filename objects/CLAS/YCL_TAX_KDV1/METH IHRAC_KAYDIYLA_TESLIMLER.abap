  METHOD ihrac_kaydiyla_teslimler.
    DATA(lt_report_tree) = it_report_tree.
    DELETE lt_report_tree WHERE level1 <> '04'.
    LOOP AT lt_report_tree INTO DATA(ls_report_tree) WHERE level3 IS NOT INITIAL.
      CASE ls_report_tree-level2.
        WHEN '0401'."ihraç kaydı ile teslimlere ait bildirim.
          APPEND VALUE #( islem_turu = ls_report_tree-level3
                          teslim_bedeli = ls_report_tree-taxamountincocodecrcy + ls_report_tree-taxbaseamountincocodecrcy
                          kdv_orani = ls_report_tree-taxratio / 100
                          ) TO cs_json-ihrac_kaydiyla_teslimler-ihrac_kaydiyla_tesl_ait_bild.
        WHEN '0402'."yüklenen kdv "TODO toplam kdv tutarı
          cs_json-ihrac_kaydiyla_teslimler-yuklenilen_kdv = ls_report_tree-taxamountincocodecrcy.
        WHEN '0403'. "KDV Ödenmeksizin Temin Edilen Mal Bedeli "TODO matrah toplamı
          cs_json-ihrac_kaydiyla_teslimler-kdv_odenmeksizin_tmn_ed_mal_bd = ls_report_tree-taxbaseamountincocodecrcy.
      ENDCASE.
    ENDLOOP.
  ENDMETHOD.