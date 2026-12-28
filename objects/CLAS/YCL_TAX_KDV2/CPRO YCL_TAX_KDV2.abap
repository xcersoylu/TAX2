  PROTECTED SECTION.
    METHODS ekler
      IMPORTING
        it_report_tree   TYPE ytax_tt_kdv2_report
        it_report_detail TYPE ytax_tt_kdv2_report_detail
      CHANGING
        cs_json          TYPE ycl_tax_kdv2=>ty_request.