@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for ND documents for GL wise Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDS_PUR_002_GL as select distinct from I_JournalEntry as Header

    inner join   I_OperationalAcctgDocItem as Item
      on  Header.CompanyCode        = Item.CompanyCode
      and Header.FiscalYear         = Item.FiscalYear
      and Header.AccountingDocument = Item.AccountingDocument
      
    left outer join ZCDS_PUR_001_FIRST_ITEM as _FirstItem
      on  _FirstItem.CompanyCode        = Item.CompanyCode
      and _FirstItem.FiscalYear         = Item.FiscalYear
      and _FirstItem.AccountingDocument = Item.AccountingDocument
      and _FirstItem.TaxItemGroup       = Item.TaxItemGroup   
      
    left outer join I_OperationalAcctgDocItem as _Vendor
      on  _Vendor.CompanyCode          = Item.CompanyCode
      and _Vendor.AccountingDocument   = Item.AccountingDocument
      and _Vendor.FiscalYear           = Item.FiscalYear
      and _Vendor.FinancialAccountType = 'K'
   
    left outer join I_OperationalAcctgDocItem as _WhtItem
      on  _WhtItem.CompanyCode                  = Item.CompanyCode
      and _WhtItem.AccountingDocument           = Item.AccountingDocument
      and _WhtItem.FiscalYear                   = Item.FiscalYear
      and _WhtItem.TransactionTypeDetermination = 'WIT'
      
    left outer join ZCDS_PUR_001_FIRST_WHT as _FirstWht
      on  _FirstWht.CompanyCode        = Item.CompanyCode
      and _FirstWht.AccountingDocument = Item.AccountingDocument
      and _FirstWht.FiscalYear         = Item.FiscalYear   
   
    left outer join I_Supplier as _Supplier
      on _Supplier.Supplier = _Vendor.Supplier
         
    // Only allow Accounting Document Types maintained
    // in ZCDS_PUR_DOC_TYPE
    inner join zcds_pur_doc_type as DocType
      on Header.AccountingDocumentType = DocType.DocType  
      
    left outer join zcds_pur_rndof_gl as Rndof
//      on Item.GLAccount = Rndof.RndofGl
      on Item.GLAccount = lpad( Rndof.RndofGl, 10, '0' )   
      
    left outer join ZCDS_TAX_CODE_RATE_001 as CGSTRate
      on Item.TaxCode = CGSTRate.TaxCode
      and CGSTRate.AccountKeyForGLAccount = 'JIC'

    left outer join ZCDS_TAX_CODE_RATE_001 as IGSTRate
      on Item.TaxCode = IGSTRate.TaxCode
      and ( IGSTRate.AccountKeyForGLAccount = 'JII'
            or IGSTRate.AccountKeyForGLAccount = 'JIM' ) 
    
    left outer join I_GLAccountText as gl_text
      on Item.GLAccount    = gl_text.GLAccount
      and gl_text.Language = 'E'
      
    left outer join ZCDS_INV_QTY_GL as _PoRef 
      on _PoRef.SupplierInvoice =
            left( Item.OriginalReferenceDocument, 10 )
      and _PoRef.FiscalYear =
            right( Item.OriginalReferenceDocument, 4 )
      and _PoRef.SupplierInvoiceItem =
            lpad( Item.TaxItemGroup, 6, '0' )
            
    left outer join ZCDS_FRT_AMT_GL as _PoFrt 
      on _PoFrt.SupplierInvoice =
            left( Item.OriginalReferenceDocument, 10 )
      and _PoFrt.FiscalYear =
            right( Item.OriginalReferenceDocument, 4 )
      and _PoFrt.TaxItemGroup = Item.TaxItemGroup 
    
    left outer join ZCDS_SERVICE_OTH_CHARGES_GL as _servc 
      on _servc.SupplierInvoice =
            left( Item.OriginalReferenceDocument, 10 )
      and _servc.FiscalYear =
            right( Item.OriginalReferenceDocument, 4 )
      and _servc.TaxItemGroup = Item.TaxItemGroup 
      
    left outer join ZCDS_BCD_AMT_GL as _bcd 
      on _bcd.SupplierInvoice =
            left( Item.OriginalReferenceDocument, 10 )
      and _bcd.FiscalYear =
            right( Item.OriginalReferenceDocument, 4 )
      and _bcd.TaxItemGroup = Item.TaxItemGroup  
      
    left outer join ZCDS_ASSESSABLE_VALUE as _assm
      on  _assm.CompanyCode        = _bcd.CompanyCode
      and _assm.FiscalYear         = _bcd.FiscalYear
      and _assm.AccountingDocument = _bcd.AccountingDocument
      and _assm.TaxItemGroup       = _bcd.TaxItemGroup   
    
    left outer join ZCDS_PO_SERVICE_ENTRY_GL as _servc_entry
      on  _servc_entry.CompanyCode        = Item.CompanyCode
      and _servc_entry.FiscalYear         = Item.FiscalYear
      and _servc_entry.AccountingDocument = Item.AccountingDocument
      and _servc_entry.TaxItemGroup       = Item.TaxItemGroup
    
    left outer join ZCDS_GRN_REFERENCE_GL as _grn_ref
      on  _grn_ref.CompanyCode        = Item.CompanyCode
      and _grn_ref.FiscalYear         = Item.FiscalYear
      and _grn_ref.AccountingDocument = Item.AccountingDocument
      and _grn_ref.TaxItemGroup       = Item.TaxItemGroup
      
    left outer join ZTF_MULTI_GRN as mul_grn
      on  mul_grn.CompanyCode          = Item.CompanyCode
      and mul_grn.AccountingDocument   = Item.AccountingDocument
      and mul_grn.FiscalYear           = Item.FiscalYear  
      and mul_grn.PurchasingDocument     = Item.PurchasingDocument
      and mul_grn.PurchasingDocumentItem = Item.PurchasingDocumentItem   
    
    left outer join ZCDS_GROUP_BY as _PoInfo
      on  _PoInfo.CompanyCode        = Item.CompanyCode
      and _PoInfo.FiscalYear         = Item.FiscalYear
      and _PoInfo.AccountingDocument = Item.AccountingDocument
      and _PoInfo.TaxItemGroup       = Item.TaxItemGroup
        
    left outer join I_PurchaseOrderItemAPI01 as _PoItem
      on  _PoItem.PurchaseOrder     = _PoInfo.PurchasingDocument
      and _PoItem.PurchaseOrderItem = _PoInfo.PurchasingDocumentItem
      
    left outer join I_PurchaseOrderAPI01 as _PurchaseOrder
      on _PurchaseOrder.PurchaseOrder = _PoInfo.PurchasingDocument   
    
    left outer join I_ProductDescription as _Product
      on  _Product.Product  = _PoInfo.Product
      and _Product.Language = 'E'
        
    left outer join I_MaterialDocumentItem_2 as _grnqty               
      on _grnqty.MaterialDocument = _PoRef.ReferenceDocument
      and _grnqty.MaterialDocumentItem = _PoRef.ReferenceDocumentItem  
    
    left outer join I_PurOrdAccountAssignmentAPI01 as _AcctAssignment
      on  _AcctAssignment.PurchaseOrder     = _PoInfo.PurchasingDocument
      and _AcctAssignment.PurchaseOrderItem = _PoInfo.PurchasingDocumentItem
      
    left outer join I_FixedAsset as _FixedAsset
      on  _FixedAsset.MasterFixedAsset = _AcctAssignment.MasterFixedAsset
      and _FixedAsset.FixedAsset         = _AcctAssignment.FixedAsset
      and _FixedAsset.CompanyCode      = Item.CompanyCode
      
    left outer join zcds_pur_tds_gl as _TdsGl
//      on _TdsGl.TdsGl = _WhtItem.GLAccount  
      on _WhtItem.GLAccount = lpad( _TdsGl.TdsGl, 10, '0' )  
    
//    /* GST GL Mapping */
//    left outer join zcds_pur_gst_gl as _GstGl
//      on _GstGl.GstGl = Item.GLAccount
        
    left outer join ZCDS_TAX_CODE_RATE_001 as _TaxRate
      on  _TaxRate.TaxCode                 = Item.TaxCode
      
    left outer join ZCDS_TAXCODE as _rcm
      on _rcm.Taxcode = Item.TaxCode     
      
    association [0..1] to I_TaxCodeText as _TaxText
      on  _TaxText.TaxCode                 = Item.TaxCode
      and _TaxText.TaxCalculationProcedure = '0TXIN'
      and _TaxText.Language                = 'E'     
      
    association [0..1] to I_AssetClassText as _AssetClassText
      on  _AssetClassText.AssetClass = _FixedAsset.AssetClass
      and _AssetClassText.Language   = 'E'          

{
      // ---------- Header (I_JournalEntry) ----------
  key Header.CompanyCode,
  key Header.FiscalYear,
  key Header.AccountingDocument,
  key Item.TaxItemGroup,

      Header.AccountingDocumentType,                 // -> Document type
      Header.PostingDate,
      Header.DocumentDate,
      Header.AccountingDocumentCreationDate    as CreationDate,
      Header.AccountingDocCreatedByUser        as CreatedByUser,
      Header.DocumentReferenceID         as SupplierInvoiceNumber,      // MIRO/invoice ref no.
      Header.OriginalReferenceDocument,                                  // MIRO no. + FY source
      Header.IsReversal,                                                 // -> reversal indicator
      Header.IsReversed,
      Header.ReversalReferenceDocument   as ReversalDocumentNo,          // -> reversal document no.
      Header.ReverseDocument,
      Header.ReverseDocumentFiscalYear,
      Header.TransactionCode,
      Header.TransactionCurrency,
      Header.CompanyCodeCurrency,
      Header.AbsoluteExchangeRate                as EffectiveExchangeRate,
      Header.ExchangeRateDate,
      Header.ExchangeRateType,

      // ---------- Item (I_OperationalAcctgDocItem) ----------
      Item.GLAccount, 
      gl_text.GLAccountName,
      
      /*----------------------------------------------------------*/
      /* MIRO Information                                         */
      /*----------------------------------------------------------*/
      left(
        Item.OriginalReferenceDocument,
        10
      ) as MiroNo,
      right(
        Item.OriginalReferenceDocument,
        4
      ) as MiroFiscalYear,   
      
      _PoInfo.BaseUnit as BaseUnit1,
      @Semantics.quantity.unitOfMeasure: 'BaseUnit1'
      _PoInfo.Quantity,
         
      _PoInfo.IN_HSNOrSACCode,
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      _PoRef.QuantityInPurchaseOrderUnit,
            
      /*----------------------------------------------------------*/
      /* Withholding Tax Code                                     */
      /*----------------------------------------------------------*/
      
      case
        when Item.TaxItemGroup = '001'
        and Item.AccountingDocumentItem = _FirstWht.FirstWhtItem
        then _WhtItem.WithholdingTaxCode
        else null
      end as WithholdingTaxCode,
//     _WhtItem.WithholdingTaxCode as WithholdingTaxCode,
      
      /*----------------------------------------------------------*/
      /* Service Entry Sheet                                        */
      /*----------------------------------------------------------*/
      _servc_entry.ServiceEntrySheet,
      
      /*----------------------------------------------------------*/
      /* Custom Miro amount                                      */
      /*----------------------------------------------------------*/
       _servc.DocumentCurrency as ser_curr,
      @Semantics.amount.currencyCode: 'ser_curr'
//      _servc.service_amt,
      case
       when Item.AccountingDocumentItem = _FirstItem.FirstItem
        then _servc.service_amt
         else null
          end as service_amt,
      
      _bcd.DocumentCurrency as bcd_curr,
      @Semantics.amount.currencyCode: 'bcd_curr'
//      _bcd.bcd_amt,
      case
       when Item.AccountingDocumentItem = _FirstItem.FirstItem
        then _bcd.bcd_amt
         else null
          end as bcd_amt,
      
      _assm.ass_curr,
      @Semantics: { amount : {currencyCode: 'ass_curr'} }
//      _assm.assessable_amt as assessable_amt,
     case
      when Item.AccountingDocumentItem = _FirstItem.FirstItem
       then _assm.assessable_amt
        else null
         end as assessable_amt,
//      _servc.DocumentCurrency as ser_curr,
//      @Semantics.amount.currencyCode: 'ser_curr'
//      _servc.service_amt,
//      
//      _bcd.DocumentCurrency as bcd_curr,
//      @Semantics.amount.currencyCode: 'bcd_curr'
//      _bcd.bcd_amt,
//      
//      _assm.ass_curr,
//      @Semantics: { amount : {currencyCode: 'ass_curr'} }
//      _assm.assessable_amt as assessable_amt,
      
      
      /*----------------------------------------------------------*/
      /* Withholding Tax                                          */
      /*----------------------------------------------------------*/
      
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when Item.TaxItemGroup = '001'
//         and _TdsGl.TdsGl is not null
//        then cast(_WhtItem.AmountInCompanyCodeCurrency as abap.dec( 23, 2 ) )
//
//        else cast( 0 as abap.dec( 23, 2 ) )
//      end as WithholdingTax,
      
      case
          when Item.TaxItemGroup = '001'
           and Item.AccountingDocumentItem = _FirstWht.FirstWhtItem
           and _TdsGl.TdsGl is not null
          then cast(_WhtItem.AmountInCompanyCodeCurrency as abap.dec( 23, 2 ) )       
          else cast( 0 as abap.dec( 23, 2 ) )
        end as WithholdingTax,
        
      /*----------------------------------------------------------*/
      /* GRN Information                                           */
      /*----------------------------------------------------------*/
      _PoRef.ReferenceDocument,
      _PoRef.ReferenceDocumentFiscalYear,   
      
      case when mul_grn.GRNLIST is null
        then _grn_ref.GRNNumber  end as GRNNumber,
          
      _grn_ref.GRNFiscalYear,
      
      _grnqty.MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      _grnqty.QuantityInBaseUnit   as GRN_Qty,
      
      /*----------------------------------------------------------*/
      /* Freight Amount                                           */
      /*----------------------------------------------------------*/
      _PoFrt.DocumentCurrency,     
      @Semantics.amount.currencyCode: 'DocumentCurrency'
//      _PoFrt.FreightAmount,
      case
	   when Item.AccountingDocumentItem = _FirstItem.FirstItem
		then _PoFrt.FreightAmount
		 else null
		  end as FreightAmount,
      
      
      /*----------------------------------------------------------*/
      /* Supplier Information                                     */
      /*----------------------------------------------------------*/
      _Supplier.SupplierFullName,
      _Supplier.TaxNumber3,
      _Supplier.BusinessPartnerPanNumber,
      _Supplier.Region,
      _Vendor.Supplier,
      /*----------------------------------------------------------*/
      /* Purchase Order Header                                    */
      /*----------------------------------------------------------*/

      _PurchaseOrder.PurchaseOrderType,
      _PurchaseOrder.PurchasingOrganization,
      _PurchaseOrder.PurchasingGroup,


      /*----------------------------------------------------------*/
      /* Purchase Order Item                                     */
      /*----------------------------------------------------------*/
      @Semantics: { amount : {currencyCode: 'CompanyCodeCurrency'} }
       Item.AmountInCompanyCodeCurrency      as TaxableValue,
       
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      _PoItem.OrderQuantity,
      _Product.ProductDescription,

      _AcctAssignment.MasterFixedAsset, 
      _FixedAsset.FixedAssetDescription,
      _FixedAsset.AssetClass,
      _AssetClassText.AssetClassDescription,
           
                                                       
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
cast(
    curr_to_decfloat_amount(
        Item.AmountInCompanyCodeCurrency
    )
    *
    cast(
        case
            when CGSTRate.cgst_rate is null
            then 0
            else CGSTRate.cgst_rate
        end
        as abap.decfloat34
    )
    / 100
    as abap.dec(24,2)
) as CGSTAmount,




      // --------------------------------
      // IGST Amount
      // JII / JIM = IGST
      // --------------------------------
     @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
cast(
    curr_to_decfloat_amount(
        Item.AmountInCompanyCodeCurrency
    )
    *
    cast(
        case
            when IGSTRate.igst_rate is null
            then 0
            else IGSTRate.igst_rate
        end
        as abap.decfloat34
    )
    / 100
    as abap.dec(24,2)
) as IGSTAmount,


      /*----------------------------------------------------------*/
      /* RCM IGST                                                     */
      /* Existing JRI logic + GST GL logic                   */
      /*----------------------------------------------------------*/
       @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
        when _rcm.TaxcodeType = 'RCM'
        then $projection.IGSTAmount
        else cast( 0 as abap.dec( 24, 2 ) )     end as RIgst,      

      /*----------------------------------------------------------*/
      /* RCM CGST                                                     */
      /* Existing JRC logic + GST GL logic                       */
      /*----------------------------------------------------------*/
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
        when _rcm.TaxcodeType = 'RCM'
        then $projection.CGSTAmount
        else cast( 0 as abap.dec( 24, 2 ) )     end as RCgst,  

      /*----------------------------------------------------------*/
      /* SGST                                                     */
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
//              _TaxRate.ND_ConditionRateRatio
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
      cast(
        division(
          cast(
            $projection.TaxableValue
            as abap.dec(21,2)
          ),
          cast(
            100 + _TaxRate.ND_ConditionRateRatio
            as abap.dec(10,2)
          ),
          6
        )
        as abap.dec(20,6)
      )
      *
      cast(
        _TaxRate.nd_igst_rate
        as abap.dec(10,2)
      )
      as abap.curr(23,2)
    )

  else
    cast(
      0 as abap.curr(23,2)
    )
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
//              _TaxRate.ND_ConditionRateRatio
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
      cast(
        division(
          cast(
            $projection.TaxableValue
            as abap.dec(21,2)
          ),
          cast(
            100 + _TaxRate.ND_ConditionRateRatio
            as abap.dec(10,2)
          ),
          6
        )
        as abap.dec(20,6)
      )
      *
      cast(
        _TaxRate.nd_cgst_rate
        as abap.dec(10,2)
      )
      as abap.curr(23,2)
    )

  else
    cast(
      0 as abap.curr(23,2)
    )
end as ND_Cgst,

      /*----------------------------------------------------------*/
      /* SGST                                                     */
      /* Existing JISN logic                      */
      /*----------------------------------------------------------*/
       @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
        $projection.ND_Cgst as ND_Sgst,         


 /*----------------------------------------------------------*/
      /* Gross Invoice Value                                      */
      /*                                                            */
      /* Taxable Value                                            */
      /* + IGST                                                    */
      /* + CGST                                                    */
      /* + SGST                                                    */
      /*----------------------------------------------------------*/

      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//       cast($projection.TaxableValue as abap.dec( 23, 2 ) )
//         +  $projection.IGSTAmount
//         +  $projection.CGSTAmount
//         +  $projection.CGSTAmount -
//       ( +  $projection.RIgst
//         +  $projection.RCgst
//         +  $projection.RSgst )
//       as GrossInvoiceValue,

        (
    cast($projection.TaxableValue as abap.dec( 23, 2 ) )
    + coalesce( $projection.IGSTAmount, cast( 0 as abap.dec( 23, 2 ) ) )
    + coalesce( $projection.CGSTAmount, cast( 0 as abap.dec( 23, 2 ) ) )
    + coalesce( $projection.CGSTAmount, cast( 0 as abap.dec( 23, 2 ) ) )
        )
        -
        (
      coalesce( $projection.RIgst, cast( 0 as abap.dec( 23, 2 ) ) )
    + coalesce( $projection.RCgst, cast( 0 as abap.dec( 23, 2 ) ) )
    + coalesce( $projection.RSgst, cast( 0 as abap.dec( 23, 2 ) ) )
         )
    as GrossInvoiceValue,


      /*----------------------------------------------------------*/
      /* Net Invoice Value                                        */
      /*----------------------------------------------------------*/

      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
        when $projection.WithholdingTax is not null
        then
             $projection.WithholdingTax
           + $projection.GrossInvoiceValue

        else
          $projection.GrossInvoiceValue

      end as NetInvoiceValue,

      
      Item.TaxCode,   
                                                        // <<VERIFY>>
//      _TaxRate.ConditionRateRatio as TaxCodeRate,
      case  when _TaxRate.VATConditionType = 'JIIN' or _TaxRate.VATConditionType = 'JICN'
       then _TaxRate.ND_ConditionRateRatio  
       else _TaxRate.ConditionRateRatio           end as TaxCodeRate,
    
    case  when _TaxRate.VATConditionType = 'JIIN'
       then _TaxRate.nd_igst_rate  
       else _TaxRate.igst_rate           end as igst_Rate, 
        
    case  when _TaxRate.VATConditionType = 'JICN'
       then _TaxRate.nd_cgst_rate
       else _TaxRate.cgst_rate           end as cgst_rate,
       
      $projection.cgst_rate                  as sgst_Rate, 
      
      _TaxText.TaxCodeName,
      Item.ProfitCenter,
      Item.Plant,                                                       // <<VERIFY>>
      Item.BusinessPlace,                                               // <<VERIFY (India loc.)>>
//      Item.SectionCode,                                                 // <<VERIFY (India loc.)>>
      _PoItem.PurchaseRequisition,
      Item.Product,
      Item.PurchasingDocument,
      Item.PurchasingDocumentItem,
      Item.BaseUnit,
      @Semantics: { quantity : {unitOfMeasure: 'BaseUnit'} }
      Item.Quantity            as InvoicedQuantity,      
      Item.TransactionTypeDetermination,
      Item.AccountingDocumentItemType,
      Item.FinancialAccountType,
      Rndof.RndofGl,
      
      case
       when mul_grn.GRNLIST is not null
        then mul_grn.GRNLIST 
         end as GRNLIST
}
where  
   ( _rcm.TaxcodeType = 'RCM ND' or _rcm.TaxcodeType = 'Non claimable/Non Deductible' )

    and  ( Item.TransactionTypeDetermination <> 'FRE' and
        Item.TransactionTypeDetermination <> 'EIN' and 
        Item.TransactionTypeDetermination <> 'EKG' and 
        Item.TransactionTypeDetermination <> 'WIT' and 
//        Item.TransactionTypeDetermination <> 'FR1' and 
        Item.TransactionTypeDetermination <> 'FR3' and
        Item.TransactionTypeDetermination <> 'PK1' )

      // exclude tax line technical item type
  and Item.AccountingDocumentItemType   <> 'T'

      // exclude vendor/customer open-item lines (financial account type K = Vendor)
  and Item.FinancialAccountType         <> 'K'

      // Exclude G/Ls maintained in Round-Off G/L master table
  and Rndof.RndofGl is null
  
  and DocType.DocType is not null
