CLASS ycl_tax_save_log DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES tt_wsjson TYPE STANDARD TABLE OF ytax_t_wsjson
      WITH EMPTY KEY.
    "Yeni beyanname süreci için ana log oluşturur
    METHODS create_log
      IMPORTING
        iv_reportname   TYPE ytax_e_reportname
        iv_companycode  TYPE bukrs
        iv_fiscalyear   TYPE gjahr
        iv_fiscalperiod TYPE monat
      EXPORTING
        ev_log_uuid     TYPE sysuuid_x16
      RAISING
        cx_uuid_error.

    "Ana log kaydını günceller
    METHODS update_log
      IMPORTING
        iv_log_uuid      TYPE sysuuid_x16
        iv_status        TYPE ytax_t_wslog-status OPTIONAL
        iv_gib_status    TYPE ytax_t_wslog-gib_status OPTIONAL
        iv_beyanname_id  TYPE ytax_t_wslog-beyanname_id OPTIONAL
        iv_beyanname_oid TYPE ytax_t_wslog-beyanname_oid OPTIONAL
        iv_approved      TYPE ytax_t_wslog-approved OPTIONAL.

    "Her HTTP çağrısının request/response kaydını oluşturur
    METHODS save_json
      IMPORTING
        iv_log_uuid   TYPE sysuuid_x16
        iv_methodname TYPE ytax_t_wsjson-methodname
        iv_request    TYPE string
        iv_response   TYPE string OPTIONAL
      EXPORTING
        ev_json_uuid  TYPE sysuuid_x16
      RAISING
        cx_uuid_error.

    "GİB beyanname ID üzerinden ana log kaydını bulur
    METHODS get_log
      IMPORTING
        iv_reportname   TYPE ytax_e_reportname
        iv_beyanname_id TYPE ytax_t_wslog-beyanname_id
      EXPORTING
        es_wslog        TYPE ytax_t_wslog.

    "Bir ana log kaydına bağlı JSON kayıtlarını getirir
    METHODS get_json
      IMPORTING
        iv_log_uuid TYPE sysuuid_x16
      EXPORTING
        et_wsjson   TYPE tt_wsjson.
    METHODS get_log_uuid
      IMPORTING
                iv_reportname      TYPE ytax_e_reportname
                iv_companycode     TYPE bukrs
                iv_fiscalyear      TYPE gjahr
                iv_fiscalperiod    TYPE monat
      RETURNING VALUE(rv_log_uuid) TYPE sysuuid_x16.
    METHODS update_json_response
      IMPORTING
        iv_json_uuid TYPE sysuuid_x16
        iv_response  TYPE string.