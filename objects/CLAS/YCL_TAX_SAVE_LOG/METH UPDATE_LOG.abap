  METHOD update_log.

    DATA ls_wslog TYPE ytax_t_wslog.

    IF iv_log_uuid IS INITIAL.
      RETURN.
    ENDIF.

    SELECT SINGLE *
      FROM ytax_t_wslog
      WHERE uuid = @iv_log_uuid
      INTO @ls_wslog.

    IF sy-subrc <> 0.
      RETURN.
    ENDIF.

    "Yalnızca gönderilen alanları güncelle
    IF iv_status IS NOT INITIAL.
      ls_wslog-status = iv_status.
    ENDIF.

    IF iv_gib_status IS NOT INITIAL.
      ls_wslog-gib_status = iv_gib_status.
    ENDIF.

    IF iv_beyanname_id IS NOT INITIAL.
      ls_wslog-beyanname_id = iv_beyanname_id.
    ENDIF.

    IF iv_beyanname_oid IS NOT INITIAL.
      ls_wslog-beyanname_oid = iv_beyanname_oid.
    ENDIF.
    IF iv_approved IS NOT INITIAL.
      ls_wslog-approved = iv_approved.
    ENDIF.
    GET TIME STAMP FIELD ls_wslog-changed_at.
    ls_wslog-changed_by = sy-uname.

    UPDATE ytax_t_wslog FROM @ls_wslog.

  ENDMETHOD.