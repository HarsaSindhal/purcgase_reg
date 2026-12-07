@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Assassable Value for GL wise Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_ASSESSABLE_VALUE as select from I_OperationalAcctgDocItem

{

key AccountingDocument,
key CompanyCode,
key FiscalYear,
key TaxItemGroup,
CompanyCodeCurrency as ass_curr,
@Semantics: { amount : {currencyCode: 'ass_curr'} }
TaxBaseAmountInCoCodeCrcy as assessable_amt

} where AccountingDocumentItemType = 'T'
