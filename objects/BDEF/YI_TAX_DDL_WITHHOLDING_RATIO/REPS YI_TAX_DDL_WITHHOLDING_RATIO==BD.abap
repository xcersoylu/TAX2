managed implementation in class zbp_i_tax_ddl_withholding_rati unique;
strict ( 2 );

define behavior for YI_TAX_DDL_WITHHOLDING_RATIO //alias <alias_name>
persistent table ytax_t_wh_ratio
lock master
authorization master ( instance )
//etag master <field_name>
{
  create ( authorization : global );
  update;
  delete;
  field ( readonly : update ) Companycode, Withholdingtaxcode;
  mapping for ytax_t_wh_ratio
    {
      Companycode         = companycode;
      Withholdingtaxcode  = withholdingtaxcode;
      Taxratio            = taxratio;
      Withholdingtaxratio = withholdingtaxratio;
    }
}