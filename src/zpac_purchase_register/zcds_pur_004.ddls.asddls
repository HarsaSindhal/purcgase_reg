@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for Non Claimable documents'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_PUR_004 as select distinct from I_OperationalAcctgDocItem as a

    left outer join I_OperationalAcctgDocItem as _Vendor
      on  _Vendor.CompanyCode          = a.CompanyCode
      and _Vendor.AccountingDocument   = a.AccountingDocument
      and _Vendor.FiscalYear           = a.FiscalYear
      and _Vendor.FinancialAccountType = 'K'

    left outer join ZCDS_GROUP_BY as _PoInfo
      on  _PoInfo.CompanyCode        = a.CompanyCode
      and _PoInfo.FiscalYear         = a.FiscalYear
      and _PoInfo.AccountingDocument = a.AccountingDocument
      and _PoInfo.TaxItemGroup       = a.TaxItemGroup

    left outer join I_OperationalAcctgDocItem as _WhtItem
      on  _WhtItem.CompanyCode                  = a.CompanyCode
      and _WhtItem.AccountingDocument           = a.AccountingDocument
      and _WhtItem.FiscalYear                   = a.FiscalYear
      and _WhtItem.TransactionTypeDetermination = 'WIT'

    left outer join I_Supplier as _Supplier
      on _Supplier.Supplier = _Vendor.Supplier

    left outer join I_PurchaseOrderAPI01 as _PurchaseOrder
      on _PurchaseOrder.PurchaseOrder = _PoInfo.PurchasingDocument

    left outer join I_PurchaseOrderItemAPI01 as _PoItem
      on  _PoItem.PurchaseOrder     = _PoInfo.PurchasingDocument
      and _PoItem.PurchaseOrderItem = _PoInfo.PurchasingDocumentItem

    left outer join I_ProductDescription as _Product
      on _Product.Product = _PoInfo.Product

    left outer join I_PurOrdAccountAssignmentAPI01 as _AcctAssignment
      on  _AcctAssignment.PurchaseOrder     = _PoInfo.PurchasingDocument
      and _AcctAssignment.PurchaseOrderItem = _PoInfo.PurchasingDocumentItem

    left outer join I_FixedAsset as _FixedAsset
      on  _FixedAsset.MasterFixedAsset = _AcctAssignment.MasterFixedAsset
      and _FixedAsset.FixedAsset         = _AcctAssignment.FixedAsset
      and _FixedAsset.CompanyCode      = a.CompanyCode

    left outer join I_AssetClassText as _AssetClassText
      on  _AssetClassText.AssetClass = _FixedAsset.AssetClass
      and _AssetClassText.Language   = 'E'

    left outer join zcds_pur_tds_gl as _TdsGl
//      on _TdsGl.TdsGl = _WhtItem.GLAccount
      on _WhtItem.GLAccount = lpad( _TdsGl.TdsGl, 10, '0' ) 

    /* GST GL Mapping */
    left outer join zcds_pur_gst_gl as _GstGl
      on _GstGl.GstGl = a.GLAccount

    left outer join zcds_pur_doc_type as _DocType
      on _DocType.DocType = a.AccountingDocumentType
      
    left outer join ZCDS_TAXCODE as _rcm
      on _rcm.Taxcode = a.TaxCode  

    left outer join zcds_pur_rndof_gl as _RndOfGl
//      on _RndOfGl.RndofGl = a.GLAccount
      on a.GLAccount = lpad( _RndOfGl.RndofGl, 10, '0' )
      
    left outer join ZCDS_INV_QTY as _PoRef
      on _PoRef.SupplierInvoice =
            left( a.OriginalReferenceDocument, 10 )
      and _PoRef.FiscalYear =
            right( a.OriginalReferenceDocument, 4 )
      and _PoRef.SupplierInvoiceItem =
            lpad( a.TaxItemGroup, 6, '0' )  
    
    left outer join ZCDS_FRT_AMT as _PoFrt 
      on _PoFrt.SupplierInvoice =
            left( a.OriginalReferenceDocument, 10 )
      and _PoFrt.FiscalYear =
            right( a.OriginalReferenceDocument, 4 )
      and _PoFrt.TaxItemGroup = a.TaxItemGroup
      
    left outer join ZCDS_SERVICE_OTH_CHARGES as _servc 
      on _servc.SupplierInvoice =
            left( a.OriginalReferenceDocument, 10 )
      and _servc.FiscalYear =
            right( a.OriginalReferenceDocument, 4 )
      and _servc.TaxItemGroup = a.TaxItemGroup 
      
    left outer join ZCDS_BCD_AMT as _bcd 
      on _bcd.SupplierInvoice =
            left( a.OriginalReferenceDocument, 10 )
      and _bcd.FiscalYear =
            right( a.OriginalReferenceDocument, 4 )
      and _bcd.TaxItemGroup = a.TaxItemGroup    
    
    left outer join ZCDS_PO_SERVICE_ENTRY as _servc_entry
      on  _servc_entry.CompanyCode        = a.CompanyCode
      and _servc_entry.FiscalYear         = a.FiscalYear
      and _servc_entry.AccountingDocument = a.AccountingDocument
      and _servc_entry.TaxItemGroup       = a.TaxItemGroup
    
    left outer join ZCDS_GRN_REFERENCE as _grn_ref
      on  _grn_ref.CompanyCode        = a.CompanyCode
      and _grn_ref.FiscalYear         = a.FiscalYear
      and _grn_ref.AccountingDocument = a.AccountingDocument
      and _grn_ref.TaxItemGroup       = a.TaxItemGroup
      
   left outer join ZTF_MULTI_GRN as mul_grn
      on  mul_grn.CompanyCode          = a.CompanyCode
      and mul_grn.AccountingDocument   = a.AccountingDocument
      and mul_grn.FiscalYear           = a.FiscalYear  
      and mul_grn.PurchasingDocument     = a.PurchasingDocument
      and mul_grn.PurchasingDocumentItem = a.PurchasingDocumentItem   
    
    left outer join I_MaterialDocumentItem_2 as _grnqty               
      on _grnqty.MaterialDocument = _PoRef.ReferenceDocument
      and _grnqty.MaterialDocumentItem = _PoRef.ReferenceDocumentItem
        
   left outer join ZCDS_TAX_CODE_RATE_001 as _TaxRate
      on  _TaxRate.TaxCode                 = a.TaxCode
  
    association [0..1] to I_JournalEntry as _JournalEntry
      on  _JournalEntry.CompanyCode        = a.CompanyCode
      and _JournalEntry.FiscalYear         = a.FiscalYear
      and _JournalEntry.AccountingDocument = a.AccountingDocument

    association [0..1] to I_TaxCodeText as _TaxText
      on  _TaxText.TaxCode                 = a.TaxCode
      and _TaxText.TaxCalculationProcedure = '0TXIN'
      and _TaxText.Language                = 'E'

{
  key a.CompanyCode,
  key a.AccountingDocument,
  key a.FiscalYear,
   a.TaxItemGroup,
      a.TaxCode,
      a.AccountingDocumentType,
      a.PostingDate,
      a.DocumentDate,
      _PoInfo.ProfitCenter,

      _Vendor.Supplier,

//      a.GLAccount,


      /*----------------------------------------------------------*/
      /* Taxable Value                                            */
      /*----------------------------------------------------------*/
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      a.AmountInCompanyCodeCurrency  as TaxableValue,

      /*----------------------------------------------------------*/
      /* IGST                                                     */
      /* Existing JII/JIM logic + GST GL logic                   */
      /*----------------------------------------------------------*/
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      cast( 0 as abap.curr( 23, 2 ) ) as Igst,

      /*----------------------------------------------------------*/
      /* CGST                                                     */
      /* Existing JIC logic + GST GL logic                       */
      /*----------------------------------------------------------*/
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      cast( 0 as abap.curr( 23, 2 ) ) as Cgst,

      /*----------------------------------------------------------*/
      /* SGST                                                     */
      /* Existing JIC logic + GST GL logic                       */
      /*----------------------------------------------------------*/
        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
        $projection.Cgst as Sgst,
        

      /*----------------------------------------------------------*/
      /* IGST                                                     */
      /* Existing JRI logic + GST GL logic                   */
      /*----------------------------------------------------------*/
       @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
       cast( 0 as abap.curr( 23, 2 ) ) as RIgst,

      /*----------------------------------------------------------*/
      /* CGST                                                     */
      /* Existing JRC logic + GST GL logic                       */
      /*----------------------------------------------------------*/
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      cast( 0 as abap.curr( 23, 2 ) ) as RCgst,

      /*----------------------------------------------------------*/
      /* SGST                                                     */
      /* Existing JRS logic + GST GL logic                       */
      /*----------------------------------------------------------*/
        @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
        $projection.RCgst as RSgst,   


      /*----------------------------------------------------------*/
      /* IGST                                                     */
      /* Existing JIIN logic                   */
      /*----------------------------------------------------------*/
       @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//       case
//  when _TaxRate.VATConditionType = 'JIIN'
//    then
//
//      cast(
//        div(
//          cast(
//            $projection.TaxableValue
//            as abap.dec(21,2)
//          ),
//          (
//            cast(100 as abap.dec(15,2))
//            +
//            cast(
//              _TaxRate.nd_igst_rate
//              as abap.dec(15,2)
//            )
//          )
//        )
//        *
//        cast(
//          _TaxRate.nd_igst_rate
//          as abap.dec(15,2)
//        )
//        as abap.curr(23,2)
//      )
//
//  else
//    cast(0 as abap.curr(23,2))
//
//end as ND_Igst,

case
  when _TaxRate.VATConditionType = 'JIIN'
  then
    cast(
      div(
        cast(
          $projection.TaxableValue
          as abap.dec(21,2)
        ),
        (
          cast(100 as abap.dec(15,2))
          +
          cast(
            coalesce( _TaxRate.nd_igst_rate, 0 )
            as abap.dec(15,2)
          )
        )
      )
      *
      cast(
        coalesce( _TaxRate.nd_igst_rate, 0 )
        as abap.dec(15,2)
      )
      as abap.curr(23,2)
    )
  else
    cast( 0 as abap.curr(23,2) )
end as ND_Igst,

      /*----------------------------------------------------------*/
      /* CGST                                                     */
      /* Existing JICN logic                       */
      /*----------------------------------------------------------*/
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//  when _TaxRate.VATConditionType = 'JICN'
//    then
//
//      cast(
//        div(
//          cast(
//            $projection.TaxableValue
//            as abap.dec(21,2)
//          ),
//          (
//            cast(100 as abap.dec(15,2))
//            +
//            cast(
//              _TaxRate.ConditionRateRatio
//              as abap.dec(15,2)
//            )
//          )
//        )
//        *
//        cast(
//          _TaxRate.nd_cgst_rate
//          as abap.dec(15,2)
//        )
//        as abap.curr(23,2)
//      )
//
//  else
//    cast(0 as abap.curr(23,2))
//
//end as ND_Cgst,

case
  when _TaxRate.VATConditionType = 'JICN'
  then
    cast(
      div(
        cast(
          $projection.TaxableValue
          as abap.dec(21,2)
        ),
        (
          cast(100 as abap.dec(15,2))
          +
          cast(
            coalesce( _TaxRate.ConditionRateRatio, 0 )
            as abap.dec(15,2)
          )
        )
      )
      *
      cast(
        coalesce( _TaxRate.nd_cgst_rate, 0 )
        as abap.dec(15,2)
      )
      as abap.curr(23,2)
    )
  else
    cast( 0 as abap.curr(23,2) )
end as ND_Cgst,

      /*----------------------------------------------------------*/
      /* SGST                                                     */
      /* Existing JISN logic                      */
      /*----------------------------------------------------------*/
       @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
        $projection.ND_Cgst as ND_Sgst,

      /*----------------------------------------------------------*/
      /* Withholding Tax                                          */
      /*----------------------------------------------------------*/

      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case

        when a.TaxItemGroup = '001'
         and _TdsGl.TdsGl is not null
        then _WhtItem.AmountInCompanyCodeCurrency

        else cast( 0 as abap.curr( 23, 2 ) )

      end as WithholdingTax,


      /*----------------------------------------------------------*/
      /* Gross Invoice Value                                      */
      /*                                                          */
      /* Taxable Value                                            */
      /* + IGST                                                   */
      /* + CGST                                                   */
      /* + SGST                                                   */
      /*----------------------------------------------------------*/

      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      (
            a.AmountInCompanyCodeCurrency

          /* RCM IGST */
          + case

              when a.TransactionTypeDetermination = 'JRI'
              then a.AmountInCompanyCodeCurrency

              when a.TransactionTypeDetermination = ''
               and _GstGl.GstGl is not null
              then a.AmountInCompanyCodeCurrency

              else cast( 0 as abap.curr( 23, 2 ) )

            end

          /* RCM CGST */
          + case

              when a.TransactionTypeDetermination = 'JRC'
              then a.AmountInCompanyCodeCurrency

              when a.TransactionTypeDetermination = ''
               and _GstGl.GstGl is not null
              then a.AmountInCompanyCodeCurrency

              else cast( 0 as abap.curr( 23, 2 ) )

            end

          /* RCM SGST */
          + case

              when a.TransactionTypeDetermination = 'JRC'
              then a.AmountInCompanyCodeCurrency

              when a.TransactionTypeDetermination = ''
               and _GstGl.GstGl is not null
              then a.AmountInCompanyCodeCurrency

              else cast( 0 as abap.curr( 23, 2 ) )

            end

      ) as GrossInvoiceValue,


      /*----------------------------------------------------------*/
      /* Net Invoice Value                                        */
      /*----------------------------------------------------------*/
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
        when a.TaxItemGroup = '001' and _TdsGl.TdsGl is not null
         then
          ( $projection.GrossInvoiceValue - _WhtItem.AmountInCompanyCodeCurrency )
        else
          ( $projection.GrossInvoiceValue )        
          end as NetInvoiceValue,


      a.TransactionCurrency,
      a.CompanyCodeCurrency,


      /*----------------------------------------------------------*/
      /* PO Information                                           */
      /*----------------------------------------------------------*/
      _PoItem.PurchaseRequisition,
      _PoInfo.PurchasingDocument,
      _PoInfo.PurchasingDocumentItem,
      _PoInfo.BaseUnit,

      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      _PoInfo.Quantity,
      
      
      /*----------------------------------------------------------*/
      /* GRN Information                                           */
      /*----------------------------------------------------------*/
      _PoRef.ReferenceDocument,
      _PoRef.ReferenceDocumentFiscalYear,
      
      case when mul_grn.GRNLIST  is not null
        then _grn_ref.GRNNumber  end as GRNNumber,
      
      _grn_ref.GRNFiscalYear,
      
      _grnqty.MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      
      case when _grnqty.QuantityInBaseUnit <> 0.000
      then _grnqty.QuantityInBaseUnit
      else _grnqty.QuantityInEntryUnit
                                        end as GRN_Qty,
      

      /*----------------------------------------------------------*/
      /* Freight Amount                                           */
      /*----------------------------------------------------------*/
      _PoFrt.DocumentCurrency,     
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      _PoFrt.FreightAmount,
      
      /*----------------------------------------------------------*/
      /* Custom Miro amount                                      */
      /*----------------------------------------------------------*/
      _servc.DocumentCurrency as ser_curr,
      @Semantics.amount.currencyCode: 'ser_curr'
      _servc.service_amt,
      _bcd.DocumentCurrency as bcd_curr,
      @Semantics.amount.currencyCode: 'bcd_curr'
      _bcd.bcd_amt,      

      /*----------------------------------------------------------*/
      /* Supplier Information                                     */
      /*----------------------------------------------------------*/
      _Supplier.SupplierFullName,
      _Supplier.TaxNumber3,
      _Supplier.BusinessPartnerPanNumber,
      _Supplier.Region,


      /*----------------------------------------------------------*/
      /* Journal Entry                                            */
      /*----------------------------------------------------------*/
      _JournalEntry.AccountingDocumentCreationDate,
      _JournalEntry.DocumentReferenceID,
      _JournalEntry.IsReversal,
      _JournalEntry.IsReversed,
      _JournalEntry.AbsoluteExchangeRate as  ExchangeRate,
      _JournalEntry.ExchangeRateDate,
      _JournalEntry.ExchangeRateType,
      _JournalEntry.OriginalReferenceDocument,
      _JournalEntry.ReversalReferenceDocument   as ReversalDocumentNo,          // -> reversal document no.
      _JournalEntry.ReverseDocument,
      _JournalEntry.ReverseDocumentFiscalYear,

      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      _PoRef.QuantityInPurchaseOrderUnit,

      /*----------------------------------------------------------*/
      /* MIRO Information                                         */
      /*----------------------------------------------------------*/

      left(
        a.OriginalReferenceDocument,
        10
      ) as MiroNo,

      right(
        a.OriginalReferenceDocument,
        4
      ) as MiroFiscalYear,


      _PoInfo.Product,
      _PoInfo.IN_HSNOrSACCode,
      _PoInfo.Plant,

      a.BusinessPlace,
      
      /*----------------------------------------------------------*/
      /* Service Entry Sheet                                        */
      /*----------------------------------------------------------*/
      _servc_entry.ServiceEntrySheet,

      /*----------------------------------------------------------*/
      /* Withholding Tax Code                                     */
      /*----------------------------------------------------------*/

      case

        when a.TaxItemGroup = '001'
        then _WhtItem.WithholdingTaxCode

        else null

      end as WithholdingTaxCode,


      _PurchaseOrder.PurchaseOrderType,
      _PurchaseOrder.PurchasingOrganization,
      _PurchaseOrder.PurchasingGroup,


      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      _PoItem.OrderQuantity,


      _Product.ProductDescription,

      _AcctAssignment.MasterFixedAsset,

      _JournalEntry.TransactionCode,


      /*----------------------------------------------------------*/
      /* Tax Code Rate                                            */
      /*----------------------------------------------------------*/

//      case
//
//        when a.TransactionTypeDetermination = 'JIC'
//
//        then cast(
//               round(
//                 _TaxRate.ConditionRateRatio * 2,
//                 2
//               )
//               as abap.dec( 18, 2 )
//             )
//
//        else cast(
//               round(
//                 _TaxRate.ConditionRateRatio,
//                 2
//               )
//               as abap.dec( 18, 2 )
//             )
//
//      end as TaxCodeRate,
     
    case when _TaxRate.VATConditionType = 'JIIN'
       then _TaxRate.nd_igst_rate 
       else _TaxRate.nd_cgst_rate         end       as  TaxCodeRate,
    
    case when _TaxRate.VATConditionType = 'JICN'
       then  _TaxRate.nd_cgst_rate        end       as  cgst_rate,
     
    case when _TaxRate.VATConditionType = 'JISN'   
       then _TaxRate.nd_cgst_rate         end       as  sgst_Rate,
   
    case when _TaxRate.VATConditionType = 'JIIN'    
       then  _TaxRate.nd_igst_rate        end       as  igst_rate,

      _TaxText.TaxCodeName,

      _FixedAsset.FixedAssetDescription,
      _FixedAsset.AssetClass,

      _AssetClassText.AssetClassDescription,

      _TdsGl.GlDes as TdsGlDescription,

      /* GST GL Description */
      _GstGl.GlDes as GstGlDescription,


      /*----------------------------------------------------------*/
      /* Round Off                                                */
      /*----------------------------------------------------------*/

      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case

        when _RndOfGl.RndofGl is not null
        then a.AmountInCompanyCodeCurrency

        else cast( 0 as abap.curr( 23, 2 ) )

      end as RoundOffAmount,


      _RndOfGl.GlDes as RoundOffGlDescription,

       
       case
       when mul_grn.GRNLIST is not null
        then mul_grn.GRNLIST 
         end as GRNLIST

}

where
  _DocType.DocType is not null
//  and _RndOfGl.RndofGl <> a.GLAccount
  and ( _rcm.TaxcodeType = 'RCM ND' or _rcm.TaxcodeType = 'Non claimable/Non Deductible' )
  and a.FinancialAccountType <> 'K'

  and a.TransactionTypeDetermination <> 'WIT'
  and a.TransactionTypeDetermination <> 'DIF'
  and a.TransactionTypeDetermination <> 'FRE'
  and a.TransactionTypeDetermination <> 'EKG'  
  and a.TransactionTypeDetermination <> 'EIN'
  and a.TransactionTypeDetermination <> 'FR1'
  and a.TransactionTypeDetermination <> 'FR3'
  and a.TransactionTypeDetermination <> 'PK1'
  
  and _RndOfGl.RndofGl is null
