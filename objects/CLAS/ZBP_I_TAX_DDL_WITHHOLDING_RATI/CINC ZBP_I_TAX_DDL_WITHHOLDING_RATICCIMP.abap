CLASS lhc_yi_tax_ddl_withholding_rat DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      keys REQUEST requested_authorizations FOR yi_tax_ddl_withholding_ratio RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR yi_tax_ddl_withholding_ratio RESULT result.

ENDCLASS.

CLASS lhc_yi_tax_ddl_withholding_rat IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

ENDCLASS.