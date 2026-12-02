projection;
strict ( 2 );

define behavior for YC_TAX_DDL_KDV2_LEVEL1 //alias <alias_name>
{
  use create;
  use update;
  use delete;

  use association _Level2 { create; }
}

define behavior for YC_TAX_DDL_KDV2_LEVEL2 //alias <alias_name>
{
  use update;
  use delete;

  use association _Level1;
  use association _Calculation { create; }
}

define behavior for YC_TAX_DDL_KDV2_CALCULATION //alias <alias_name>
{
  use update;
  use delete;

  use association _Level1;
  use association _Level2;
}