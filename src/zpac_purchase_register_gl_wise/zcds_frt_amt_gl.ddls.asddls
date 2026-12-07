@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for Freight Amount for GL wise Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_FRT_AMT_GL as select from I_OperationalAcctgDocItem as a

    left outer join I_SuplrInvcItemPurOrdRefAPI01 as _PoRef
      on 
       _PoRef.SupplierInvoice =
            left( a.OriginalReferenceDocument, 10 )
            
      and _PoRef.PurchaseOrder = a.PurchasingDocument
      and _PoRef.PurchaseOrderItem = a.PurchasingDocumentItem

      and _PoRef.FiscalYear =
            right( a.OriginalReferenceDocument, 4 )

//      and _PoRef.SupplierInvoiceItem =
//            lpad( a.AccountingDocumentItem, 6, '0' )

    left outer join zcds_pur_freight_condition as zfreight
      on zfreight.ConditionType =
           _PoRef.SuplrInvcDeliveryCostCndnType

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
      _PoRef.ReferenceDocumentFiscalYear,

      zfreight.ConditionType as FreightConditionType,
      
      _PoRef.DocumentCurrency,
      
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      _PoRef.SupplierInvoiceItemAmount as FreightAmount

      

}
where zfreight.ConditionType is not null
      and zfreight.ConditionTypeDes = 'Freight' 

      
