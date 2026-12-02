  PROTECTED SECTION.
    METHODS ekler IMPORTING it_report_tree   TYPE ytax_tt_kdv1_report
                                 it_report_detail TYPE ytax_tt_kdv1_report_detail CHANGING cs_json TYPE ty_kdv1_json.
    METHODS indirimler IMPORTING it_report_tree   TYPE ytax_tt_kdv1_report
                                 it_report_detail TYPE ytax_tt_kdv1_report_detail CHANGING cs_json TYPE ty_kdv1_json.
    METHODS istisnalar IMPORTING it_report_tree   TYPE ytax_tt_kdv1_report
                                 it_report_detail TYPE ytax_tt_kdv1_report_detail CHANGING cs_json TYPE ty_kdv1_json.
    METHODS ihrac_kaydiyla_teslimler IMPORTING it_report_tree   TYPE ytax_tt_kdv1_report
                                 it_report_detail TYPE ytax_tt_kdv1_report_detail CHANGING cs_json TYPE ty_kdv1_json.
    METHODS matrah IMPORTING it_report_tree   TYPE ytax_tt_kdv1_report
                                 it_report_detail TYPE ytax_tt_kdv1_report_detail CHANGING cs_json TYPE ty_kdv1_json.
    METHODS sonuc_hesaplari IMPORTING it_report_tree   TYPE ytax_tt_kdv1_report
                                 it_report_detail TYPE ytax_tt_kdv1_report_detail CHANGING cs_json TYPE ty_kdv1_json.
    METHODS get_einvoice_type CHANGING ct_invoicetype TYPE tt_einvoice_type.
