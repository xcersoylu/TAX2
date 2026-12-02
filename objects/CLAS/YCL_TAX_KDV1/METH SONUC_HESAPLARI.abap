  METHOD sonuc_hesaplari.
    DATA(lt_report_tree) = it_report_tree.
    DELETE lt_report_tree WHERE level1 <> '06'.
    LOOP AT lt_report_tree INTO DATA(ls_report_tree).
      CASE ls_report_tree-level2.
        WHEN '0601'. "krediKartiIleTahsilEdilenBedel

        WHEN '0602'. "ihtiraziKayitAciklama

        WHEN '0603'. "duzeltmeAciklama

      ENDCASE.
    ENDLOOP.
  ENDMETHOD.