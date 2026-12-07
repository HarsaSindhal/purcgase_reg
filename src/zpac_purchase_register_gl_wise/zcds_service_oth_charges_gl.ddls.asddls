@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for Service & Other Chargesfor Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_SERVICE_OTH_CHARGES_GL as select from I_OperationalAcctgDocItem as a

    left outer join I_SuplrInvcItemPurOrdRefAPI01 as _PoRef
      on  _PoRef.SupplierInvoice =
            left( a.OriginalReferenceDocument, 10 )
              and a.TaxItemGroup  = right(_PoRef.SupplierInvoiceItem, 3)    
//       and _PoRef.SupplierInvoiceItem =
//            lpad( a.TaxItemGroup, 6, '0' )    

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

      _PoRef.ReferenceDocument,
      _PoRef.ReferenceDocumentFiscalYear,

      zfreight.ConditionType as FreightConditionType,
      
      _PoRef.DocumentCurrency,
      
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      _PoRef.SupplierInvoiceItemAmount as service_amt

      

}
where zfreight.ConditionType is not null
      and  zfreight.ConditionTypeDes = 'Service & Other Charges' // or zfreight.ConditionTypeDes like '%SWS%' )
