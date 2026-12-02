  PRIVATE SECTION.
    DATA: ms_request       TYPE ytax_s_kdv1_request,
          ms_response      TYPE ytax_s_kdv1_response,
          mt_document      TYPE ytax_tt_kdv1_document,
          mt_document_item TYPE ytax_tt_kdv1_document_item,
          mt_tree          TYPE ytax_tt_kdv1_report,
          mt_tree_detail   TYPE ytax_tt_kdv1_report_detail.
    CONSTANTS: mc_header_content TYPE string VALUE 'content-type',
               mc_content_type   TYPE string VALUE 'text/json'.