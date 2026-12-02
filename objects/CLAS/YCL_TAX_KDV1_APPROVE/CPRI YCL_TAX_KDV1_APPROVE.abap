  PRIVATE SECTION.
    DATA ms_request TYPE ytax_s_kdv1_approve_req.
    DATA ms_response TYPE ytax_s_kdv1_approve_res.
    CONSTANTS: mc_header_content TYPE string VALUE 'content-type',
               mc_content_type   TYPE string VALUE 'text/json'.