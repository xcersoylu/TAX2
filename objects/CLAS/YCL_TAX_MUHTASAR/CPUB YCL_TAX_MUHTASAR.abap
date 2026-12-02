CLASS ycl_tax_muhtasar DEFINITION
  PUBLIC
  CREATE PUBLIC .

  PUBLIC SECTION.
    DATA mv_companycode TYPE bukrs.
    DATA mv_fiscalyear TYPE gjahr.
    DATA mv_fiscalperiod TYPE monat.
    DATA ms_company_parameters TYPE ytax_t_com_param.
    DATA mt_report_parameters TYPE TABLE OF ytax_t_rep_param.
    CLASS-METHODS factory IMPORTING iv_companycode   TYPE bukrs
                                    iv_fiscalyear    TYPE gjahr
                                    iv_fiscalperiod  TYPE monat
                          RETURNING VALUE(ro_object) TYPE REF TO ycl_tax_muhtasar.
    METHODS constructor
      IMPORTING
        iv_companycode  TYPE bukrs
        iv_fiscalyear   TYPE gjahr
        iv_fiscalperiod TYPE monat.
    METHODS get_documents EXPORTING et_documents TYPE ytax_tt_muh_document.
    METHODS create_hierarchy IMPORTING it_documents     TYPE ytax_tt_muh_document
                             EXPORTING et_report_tree   TYPE ytax_tt_muh_report
                                       et_report_detail TYPE ytax_tt_muh_report_detail.