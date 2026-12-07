@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Analytical Queries for Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
@Analytics.query: true
@ObjectModel.modelingPattern: #ANALYTICAL_QUERY
@ObjectModel.supportedCapabilities: [ #ANALYTICAL_QUERY ]

define view entity ZCDS_PUR_REG_QUERIES
  as select distinct from ZCDS_PUR_REG_CUBE
{
    /* Company Code */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Company Code'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: true
    }
    @Consumption.valueHelpDefinition: [
      {
        entity: {
          name: 'I_CompanyCodeVH',
          element: 'CompanyCode'
        }
      }
    ]
    key CompanyCode,
    
        /* Fiscal Year */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Fiscal Year'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: false
    }
    @Consumption.valueHelpDefinition: [
      {
        entity: {
          name: 'I_FiscalYear',
          element: 'FiscalYear'
        }
      }
    ]
    key FiscalYear,

    /* Accounting Document */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Accounting Document'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: false
    }
    @Consumption.valueHelpDefinition: [
      {
        entity: {
          name: 'I_JournalEntryStdVH',
          element: 'AccountingDocument'
        }
      }
    ]
    key AccountingDocument,

    /* Tax Item Group */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Tax Item Group'
    key TaxItemGroup,
    
    /* Accounting Document Type */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Accounting Document Type'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: false
    }
    @Consumption.valueHelpDefinition: [
      {
        entity: {
          name: 'ZCDS_PUR_DOC_TYPE',
          element: 'DOC_TYPE'
        }
      }
    ]
    AccountingDocumentType,
    
    /* Posting Date */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Posting Date'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: true
    }
    PostingDate,

    /* Document Date */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Document Date'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: false
    }
    DocumentDate,
    
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Creation Date'
    AccountingDocumentCreationDate,
    
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Profit Center'
    ProfitCenter,

    /* Supplier */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Supplier'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: false
    }
     @Consumption.valueHelpDefinition: [
      {
        entity: {
          name: 'I_Supplier',
          element: 'Supplier'
        }
      }
    ]
    Supplier,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Supplier Name'
    SupplierFullName,
        
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'GST Registration Number'
    TaxNumber3,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'PAN Number'
    BusinessPartnerPanNumber,
        
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Region'
    Region,
    
    
//    /* G/L Account */
//    @AnalyticsDetails.query.hidden: true
//    @AnalyticsDetails.query.axis: #ROWS
//    @EndUserText.label: 'G/L Account'
//    @Consumption.filter: {
//      selectionType: #INTERVAL,
//      multipleSelections: true,
//      mandatory: false
//    }
//     @Consumption.valueHelpDefinition: [
//      {
//        entity: {
//          name: 'I_GLAccountStdVH',
//          element: 'GLAccount'
//        }
//      }
//    ]
//    GLAccount,
              
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Plant'
    Plant,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Business Place'
    BusinessPlace,
    
    /* Tax */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Tax Code'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: false
    }
    TaxCode,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Tax Code Name'
    TaxCodeName,
    
    /* Tax Rate */
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Tax Code Rate'
    TaxCodeRate,
    
    /* Tax Rate */
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'CGST Tax Rate'
    cgst_rate,
    
    /* Tax Rate */
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'SGST Tax Rate'
    sgst_Rate,
    
    /* Tax Rate */
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'IGST Tax Rate'
    igst_Rate,
 
    /* Amount Measures */
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Taxable Value'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    TaxableValue,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'IGST'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    Igst,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'CGST'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    Cgst,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'SGST'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    Sgst,
    
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'RCM IGST'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    RIgst,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'RCM CGST'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    RCgst,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'RCM SGST'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    RSgst,
    
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'ND IGST'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    ND_Igst,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'ND CGST'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    ND_Cgst,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'ND  SGST'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    ND_Sgst,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Withholding Tax'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    WithholdingTax,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Gross Invoice Value'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    GrossInvoiceValue,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Net Invoice Value'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    NetInvoiceValue,

    /* Currency Fields */

    @EndUserText.label: 'Document Currency'
    DocumentCurrency,
    
    @EndUserText.label: 'Service Charges Currency'
    ser_curr,
    
    @EndUserText.label: 'BCD Currency'
    bcd_curr,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Freight Amount'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    FreightAmount,
    
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Assessable Value'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    Assessable_Amt,
    
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Service & Other Charges'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    service_amt,
    
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'BCD Amount'
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    bcd_amt, 
    

    @EndUserText.label: 'Transaction Currency'
    TransactionCurrency,


    @EndUserText.label: 'Company Code Currency'
    CompanyCodeCurrency,

//    /* Transaction Type */
//    @AnalyticsDetails.query.hidden: true
//    @AnalyticsDetails.query.axis: #ROWS
//    @EndUserText.label: 'Transaction Type Determination'
//    TransactionTypeDetermination,

   /* Purchase Requisition */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Purchase Requisition'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: false
    }
     @Consumption.valueHelpDefinition: [
      {
        entity: {
          name: 'I_PurchaseRequisitionAPI01',
          element: 'PurchaseRequisition'
        }
      }
    ]
    PurchaseRequisition,

    /* Purchase Order */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Purchase Order'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: false
    }
     @Consumption.valueHelpDefinition: [
      {
        entity: {
          name: 'I_PurchasingDocumentStdVH',
          element: 'PurchasingDocument'
        }
      }
    ]
    PurchasingDocument,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Purchase Order Item'
    PurchasingDocumentItem,

    /* Purchase Order Details */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Purchase Order Type'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true }
    PurchaseOrderType,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Purchasing Organization'
    PurchasingOrganization,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Purchasing Group'
    PurchasingGroup,   
    
    /* Quantity */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Base Unit'
    BaseUnit,
        
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'MaterialBaseUnit'
    MaterialBaseUnit,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'GRN Quantity'
    @Semantics.quantity.unitOfMeasure: 'BaseUnit'
    GRN_Qty,

    /* Reference Document */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'GRN No.'
     GRNNumber,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'GRN Fiscal Year'
//    ReferenceDocumentFiscalYear,
     GRNFiscalYear,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Document Reference ID'
    DocumentReferenceID,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Is Reversal'
    IsReversal,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Is Reversed'
    IsReversed,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Exchange Rate'
    ExchangeRate,   
    
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Exchange Rate Date'
    ExchangeRateDate,
    
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Exchange Rate Type'
    ExchangeRateType,

    /* MIRO */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'MIRO Number'
    @Consumption.filter: {
      selectionType: #INTERVAL,
      multipleSelections: true,
      mandatory: false }
    MiroNo,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'MIRO Fiscal Year'
    MiroFiscalYear,
    
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Service Entry Sheet'
    ServiceEntrySheet,

    /* Product */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Product'
    Product,
       
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Product Description'
    ProductDescription,    

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'HSN / SAC Code'
    IN_HSNOrSACCode,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Withholding Tax Code'
    WithholdingTaxCode,

    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Order Quantity'
    @Semantics.quantity.unitOfMeasure: 'BaseUnit'
    OrderQuantity,
    
    @AnalyticsDetails.query.axis: #COLUMNS
    @EndUserText.label: 'Invoice Quantity'
    @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
//    QuantityInPurchaseOrderUnit,
     Quantity,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Transaction Code'
    TransactionCode,
       
    /* Fixed Asset */
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Fixed Asset'
    MasterFixedAsset,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Fixed Asset Description'
    FixedAssetDescription, 

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Asset Class'
    AssetClass,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Asset Class Description'
    AssetClassDescription,
    
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Invoice Reference'
    OriginalReferenceDocument,
    
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Reversal Document No'
    ReversalDocumentNo,
    
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Reverse Document'
    ReverseDocument,
    
    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Reverse Document Fiscal Year'
    ReverseDocumentFiscalYear,

    @AnalyticsDetails.query.axis: #ROWS
    @EndUserText.label: 'Multi GRN No'
    GRNLIST
    
}
