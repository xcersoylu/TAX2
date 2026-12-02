CLASS lhc_yi_tax_ddl_kdv1_level1 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      keys REQUEST requested_authorizations FOR yi_tax_ddl_kdv1_level1 RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      REQUEST requested_authorizations FOR yi_tax_ddl_kdv1_level1 RESULT result.

ENDCLASS.

CLASS lhc_yi_tax_ddl_kdv1_level1 IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  result-%create = if_abap_behv=>auth-allowed.
  ENDMETHOD.

ENDCLASS.