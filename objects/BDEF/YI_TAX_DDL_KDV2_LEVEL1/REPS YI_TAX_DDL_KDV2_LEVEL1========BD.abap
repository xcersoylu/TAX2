managed implementation in class zbp_i_tax_ddl_kdv2_level1 unique;
strict ( 2 );

define behavior for YI_TAX_DDL_KDV2_LEVEL1 //alias <alias_name>
persistent table ytax_t_kdv2_lvl1
lock master
authorization master ( instance )
//etag master <field_name>
{
  create ( authorization : global );
  update;
  delete;
  field ( readonly:update ) Companycode, Level1;
  association _Level2 { create; }
  mapping for ytax_t_kdv2_lvl1
    {
      Companycode = companycode;
      Level1      = level1;
    }
}

define behavior for YI_TAX_DDL_KDV2_LEVEL2 //alias <alias_name>
persistent table ytax_t_kdv2_lvl2
lock dependent by _Level1
authorization dependent by _Level1
//etag master <field_name>
{
  update;
  delete;
  field ( readonly ) Companycode, Level1;
  field ( readonly : update ) Level2;
  association _Level1;
  association _Calculation { create; }
  mapping for ytax_t_kdv2_lvl2
    {
      Companycode = companycode;
      Level1      = level1;
      Level2      = level2;
    }
}

define behavior for YI_TAX_DDL_KDV2_CALCULATION //alias <alias_name>
persistent table ytax_t_kdv2_calc
lock dependent by _Level1
authorization dependent by _Level1
//etag master <field_name>
{
  update;
  delete;
  field ( readonly  ) Companycode, Level1, Level2;
  field ( readonly :update ) Transactiontype, Paymenttype, Taxcode, Account, Documenttype, Conditiontype;
  association _Level1;
  association _Level2;
  mapping for ytax_t_kdv2_calc
    {
      Companycode      = companycode;
      Level1           = level1;
      Level2           = level2;
      Transactiontype  = transactiontype;
      Paymenttype      = paymenttype;
      Taxcode          = taxcode;
      Account          = account;
      Documenttype     = documenttype;
      Conditiontype    = conditiontype;
      Debitcreditcode  = debitcreditcode;
      Withholdingfield = withholdingfield;
      Notificationtype = notificationtype;
    }
}