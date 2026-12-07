@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for Tax Code Rate'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_TAX_CODE_RATE as select from I_TaxCodeRate
{
   key TaxCode,
   
   max(CndnRecordValidityEndDate) as vld_end_dt 
}
where ( AccountKeyForGLAccount = 'JIC' 
     or AccountKeyForGLAccount = 'JII' 
     or AccountKeyForGLAccount = 'JIM'
     or VATConditionType = 'JICN'
//     or VATConditionType = 'JISN'
     or VATConditionType = 'JIIN'
      )
group by
    TaxCode
    

