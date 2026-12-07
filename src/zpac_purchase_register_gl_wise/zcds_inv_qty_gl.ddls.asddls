@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for Invoice Quantity for GL wise Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_INV_QTY_GL as select from I_OperationalAcctgDocItem as a
left outer join I_SuplrInvcItemPurOrdRefAPI01 as _PoRef
      on  _PoRef.SupplierInvoice =
            left( a.OriginalReferenceDocument, 10 )
      and _PoRef.FiscalYear =
            right( a.OriginalReferenceDocument, 4 )
      and _PoRef.SupplierInvoiceItem =
            lpad( a.AccountingDocumentItem, 6, '0' )
      and _PoRef.SuplrInvcDeliveryCostCndnType = ' '
      
{
  key a.AccountingDocument,
  key a.TaxItemGroup,
  key a.CompanyCode,
  key a.FiscalYear,
   _PoRef.SupplierInvoice,
   _PoRef.SupplierInvoiceItem,
      _PoRef.PurchaseOrderQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      _PoRef.QuantityInPurchaseOrderUnit,
      _PoRef.ReferenceDocument,
      _PoRef.ReferenceDocumentItem,
      _PoRef.ReferenceDocumentFiscalYear
      
} where _PoRef.SuplrInvcDeliveryCostCndnType = ''
