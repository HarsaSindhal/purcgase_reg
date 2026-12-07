@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for Service Entry Sheet for Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDS_PO_SERVICE_ENTRY_GL as select from I_OperationalAcctgDocItem as a

    inner join I_PurchaseOrderItemAPI01 as b
      on  b.PurchaseOrder     = a.PurchasingDocument
      and b.PurchaseOrderItem = a.PurchasingDocumentItem

    left outer join I_SuplrInvcItemPurOrdRefAPI01 as c
      on  c.PurchaseOrder     = a.PurchasingDocument
      and c.PurchaseOrderItem = a.PurchasingDocumentItem
      and c.SupplierInvoice   = substring( a.OriginalReferenceDocument, 1, 10 )

{
//  key a.OriginalReferenceDocument,
  key a.AccountingDocument,
  key a.FiscalYear,
  key a.CompanyCode,
  key a.TaxItemGroup,

      a.PurchasingDocument,
      a.PurchasingDocumentItem,

      b.AccountAssignmentCategory,

      c.ReferenceDocument as ServiceEntrySheet
}

where b.ProductType = '2'
