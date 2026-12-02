  METHOD get_log.

    CLEAR es_wslog.

    IF iv_beyanname_id IS INITIAL.
      RETURN.
    ENDIF.

    SELECT SINGLE *
      FROM ytax_t_wslog
      WHERE reportname   = @iv_reportname
        AND beyanname_id = @iv_beyanname_id
      INTO @es_wslog.

  ENDMETHOD.