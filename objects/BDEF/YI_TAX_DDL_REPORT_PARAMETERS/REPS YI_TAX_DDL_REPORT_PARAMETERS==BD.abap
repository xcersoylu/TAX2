managed implementation in class zbp_i_tax_ddl_report_parameter unique;
strict ( 2 );

define behavior for YI_TAX_DDL_REPORT_PARAMETERS //alias <alias_name>
persistent table ytax_t_rep_param
lock master
authorization master ( instance )
//etag master <field_name>
{
  create ( authorization : global );
  update;
  delete;
  field ( readonly : update ) Companycode, Reportname, Name;
  mapping for ytax_t_rep_param
    {
      Companycode = companycode;
      Reportname  = reportname;
      Name        = name;
      Value       = value;
      Description = description;
    }
}