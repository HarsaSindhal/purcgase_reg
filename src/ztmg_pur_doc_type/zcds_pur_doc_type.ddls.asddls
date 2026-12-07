@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for document type'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zcds_pur_doc_type as select from ztb_pur_doc_type
{
    key ser_no as SerNo,
    doc_type as DocType
}
