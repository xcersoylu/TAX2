  METHOD fill_service_message.
    LOOP AT is_messages-success_messages INTO DATA(ls_success).
      APPEND VALUE #(
        step               = iv_step
        message_type       = 'S'
        message            = ls_success-message
        message_code       = ls_success-message_code
        message_identifier = ls_success-message_identifier
      ) TO ct_messages.
    ENDLOOP.
    LOOP AT is_messages-error_messages INTO DATA(ls_error).
      APPEND VALUE #(
        step               = iv_step
        message_type       = 'E'
        message            = ls_error-message
        message_code       = ls_error-message_code
        message_identifier = ls_error-message_identifier
      ) TO ct_messages.
    ENDLOOP.
    LOOP AT is_messages-warning_messages INTO DATA(ls_warning).
      APPEND VALUE #(
        step               = iv_step
        message_type       = 'W'
        message            = ls_warning-message
        message_code       = ls_warning-message_code
        message_identifier = ls_warning-message_identifier
      ) TO ct_messages.
    ENDLOOP.
    LOOP AT is_messages-info_messages INTO DATA(ls_info).
      APPEND VALUE #(
        step               = iv_step
        message_type       = 'I'
        message            = ls_info-message
        message_code       = ls_info-message_code
        message_identifier = ls_info-message_identifier
      ) TO ct_messages.
    ENDLOOP.
  ENDMETHOD.