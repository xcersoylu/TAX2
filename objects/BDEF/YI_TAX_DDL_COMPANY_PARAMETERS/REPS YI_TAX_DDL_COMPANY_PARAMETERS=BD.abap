managed implementation in class zbp_i_tax_ddl_company_paramete unique;
strict ( 2 );

define behavior for YI_TAX_DDL_COMPANY_PARAMETERS //alias <alias_name>
persistent table ytax_t_com_param
lock master
authorization master ( instance )
//etag master <field_name>
{
  create ( authorization : global );
  update;
  delete;
  field ( readonly : update ) Companycode;
  mapping for ytax_t_com_param
    {
      Companycode = companycode;
      Channel     = channel;
      Mvkn        = mvkn;
      Entegrator  = entegrator;
      Taxoffice   = taxoffice;
      Titletype   = titletype;
      Mtckn       = mtckn;
      Mname       = mname;
      Msurname    = msurname;
      Memail      = memail;
      Mphone      = mphone;
      Dtckn       = dtckn;
      Dvkn        = dvkn;
      Dname       = dname;
      Dsurname    = dsurname;
      Demail      = demail;
      Dphone      = dphone;
      Kttckn      = kttckn;
      Ktvkn       = ktvkn;
      Ktname      = ktname;
      Ktsurname   = ktsurname;
      Ktemail     = ktemail;
      Ktphone     = ktphone;
      Classname   = classname;
      Apikey      = apikey;
    }
}