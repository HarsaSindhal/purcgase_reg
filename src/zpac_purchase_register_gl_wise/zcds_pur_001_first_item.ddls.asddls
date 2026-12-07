@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'First Accounting Item by Tax Item Group'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_PUR_001_FIRST_ITEM
  as select from I_OperationalAcctgDocItem as Item
{
  key Item.CompanyCode         as CompanyCode,
  key Item.FiscalYear          as FiscalYear,
  key Item.AccountingDocument  as AccountingDocument,
  key Item.TaxItemGroup        as TaxItemGroup,

      min( Item.AccountingDocumentItem ) as FirstItem
}
group by
  Item.CompanyCode,
  Item.FiscalYear,
  Item.AccountingDocument,
  Item.TaxItemGroup


