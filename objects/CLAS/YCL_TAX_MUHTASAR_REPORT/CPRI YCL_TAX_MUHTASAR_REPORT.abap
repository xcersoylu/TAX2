  PRIVATE SECTION.
    DATA: ms_request     TYPE ytax_s_muh_request,
          ms_response    TYPE ytax_s_muh_response,
          mt_document    TYPE ytax_tt_muh_document,
          mt_tree        TYPE ytax_tt_muh_report,
          mt_tree_detail TYPE ytax_tt_muh_report_detail.
    CONSTANTS: mc_header_content TYPE string VALUE 'content-type',
               mc_content_type   TYPE string VALUE 'text/json'.