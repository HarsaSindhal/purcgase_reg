@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for GRN Reference'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_GRN_REFERENCE
  as select distinct from I_OperationalAcctgDocItem as a

    left outer join I_PurchaseOrderItemAPI01 as b
      on  b.PurchaseOrder     = a.PurchasingDocument
      and b.PurchaseOrderItem = a.PurchasingDocumentItem

    left outer join I_SuplrInvcItemPurOrdRefAPI01 as c
      on  c.PurchaseOrder     = a.PurchasingDocument
      and c.PurchaseOrderItem = a.PurchasingDocumentItem
      and c.SupplierInvoice   = substring( a.OriginalReferenceDocument, 1, 10 )

{

  key a.AccountingDocument,
  key a.FiscalYear,
  key a.CompanyCode,
  key a.TaxItemGroup,
      a.PurchasingDocument,
      a.PurchasingDocumentItem,
      a.OriginalReferenceDocument as miro,
      c.ReferenceDocument as GRNNumber,
      c.ReferenceDocumentFiscalYear as GRNFiscalYear
      
}
where b.ProductType <> '2'

union

select from I_OperationalAcctgDocItem as a

    left outer join I_PurchaseOrderItemAPI01 as b
      on  b.PurchaseOrder     = a.PurchasingDocument
      and b.PurchaseOrderItem = a.PurchasingDocumentItem

    left outer join I_SuplrInvcItemPurOrdRefAPI01 as c
      on  c.PurchaseOrder     = a.PurchasingDocument
      and c.PurchaseOrderItem = a.PurchasingDocumentItem
      and c.SupplierInvoice   = substring( a.OriginalReferenceDocument, 1, 10 )

    left outer join I_PurchaseOrderHistoryAPI01 as d
      on  d.PurchaseOrder     = a.PurchasingDocument
      and d.PurchaseOrderItem = a.PurchasingDocumentItem
      and d.ReferenceDocument = c.ReferenceDocument

{
  key a.AccountingDocument,
  key a.FiscalYear,
  key a.CompanyCode,
  key a.TaxItemGroup,
      a.PurchasingDocument,
      a.PurchasingDocumentItem,
      a.OriginalReferenceDocument as miro,
      d.PurchasingHistoryDocument as GRNNumber,
      d.PurchasingHistoryDocumentYear as GRNFiscalYear

}
where b.ProductType = '2'
  and d.PurchasingHistoryCategory = 'E'
  
  
