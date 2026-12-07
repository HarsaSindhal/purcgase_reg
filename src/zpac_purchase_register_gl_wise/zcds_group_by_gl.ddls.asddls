@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for GroupBy documents for GL wise Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_GROUP_BY_GL as select from I_OperationalAcctgDocItem as aa
 
  association [0..1] to zcds_pur_doc_type as _DocType
    on  _DocType.DocType  = aa.AccountingDocumentType
//    and _DocType.DocUsage = 'ZERO'
 
{
key aa.CompanyCode,
key aa.FiscalYear,
key aa.AccountingDocument,
    aa.PurchasingDocument,
    aa.TaxItemGroup,
    aa.PurchasingDocumentItem,
    aa.BaseUnit,
    @Semantics: { quantity : {unitOfMeasure: 'BaseUnit'} }
    aa.Quantity,
    aa.Product,
    aa.IN_HSNOrSACCode,
    aa.Plant,
    aa.ProfitCenter
 
}
where
(
       aa.AccountingDocumentItemType     <> 'T'
   and aa.FinancialTransactionType       <> 'K'
   and aa.TransactionTypeDetermination   <> 'WIT'
 
   -- was: AccountingDocumentType = 'RE' or 'ZA' (hardcoded list, Y1 excluded)
   and _DocType.DocType is not null
)
group by
aa.CompanyCode,
aa.FiscalYear,
aa.AccountingDocument,
aa.PurchasingDocument,
aa.PurchasingDocumentItem,
aa.TaxItemGroup,
aa.BaseUnit,
aa.Quantity,
aa.Product,
aa.IN_HSNOrSACCode,
aa.Plant,
aa.ProfitCenter
