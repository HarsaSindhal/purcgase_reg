@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for Special Tax Codes'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_TAXCODE as select from ztab_taxcode
{
    key ser_no,
        taxcode as Taxcode,
        taxcode_type as TaxcodeType
}
