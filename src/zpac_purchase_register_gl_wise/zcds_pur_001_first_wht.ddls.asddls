@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'For With Holding Tax, to remove duplicate data'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_PUR_001_FIRST_WHT as select from I_OperationalAcctgDocItem as a
{
  key a.CompanyCode,
  key a.AccountingDocument,
  key a.FiscalYear,

      min( a.AccountingDocumentItem ) as FirstWhtItem
}
where a.TaxItemGroup = '001'
group by
  a.CompanyCode,
  a.AccountingDocument,
  a.FiscalYear
