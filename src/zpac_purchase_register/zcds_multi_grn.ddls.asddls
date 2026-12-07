@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for multiple GRN'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcds_multi_grn as select distinct from ZCDS_GRN_REFERENCE
{
    key AccountingDocument,
    key FiscalYear,
    key CompanyCode,
    key TaxItemGroup,
    PurchasingDocument,
    PurchasingDocumentItem,
    miro,
    GRNNumber,
    GRNFiscalYear,
    
    @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_MULTI_GRN_VERTUAL'
    cast( ' ' as abap.char(500) ) as GRNLIST
    
}


