@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for Tax Code Rate'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_TAX_CODE_RATE_001 as select from ZCDS_TAX_CODE_RATE as A
left outer join I_TaxCodeRate as B on A.TaxCode = B.TaxCode and A.vld_end_dt = B.CndnRecordValidityEndDate
{
   key B.TaxCode,
   
   case B.AccountKeyForGLAccount
   when 'JIC'
   then cast((B.ConditionRateRatio * 2) as abap.dec(24,2))
   when 'JICN'
   then cast((B.ConditionRateRatio * 2) as abap.dec(24,2))
   when 'JII'
   then cast(B.ConditionRateRatio as abap.dec(24,2)) 
   when 'JIM'
   then cast(B.ConditionRateRatio as abap.dec(24,2)) 
    else cast('0.00' as abap.dec(24,2))
    end as ConditionRateRatio,
    
   case B.VATConditionType
   when 'JICN'
   then cast((B.ConditionRateRatio * 2) as abap.dec(24,2)) 
    when 'JIIN'
   then cast(B.ConditionRateRatio as abap.dec(24,2))
   else cast('0.00' as abap.dec(24,2))
    end as ND_ConditionRateRatio,
    
   case B.AccountKeyForGLAccount
   when 'JIC'
   then cast((B.ConditionRateRatio) as abap.dec(24,2)) 
   else cast('0.00' as abap.dec(24,2))                     end as cgst_rate,
   
   case B.AccountKeyForGLAccount
   when 'JII' 
   then cast((B.ConditionRateRatio) as abap.dec(24,2)) 
   when 'JIM'
   then cast(B.ConditionRateRatio as abap.dec(24,2)) 
   else cast('0.00' as abap.dec(24,2))                     end as igst_rate,
   
   
   case B.VATConditionType
   when 'JICN'
   then cast((B.ConditionRateRatio) as abap.dec(24,2)) 
   else cast('0.00' as abap.dec(24,2))                     end as nd_cgst_rate,
   
   case B.VATConditionType
   when 'JIIN' 
   then cast((B.ConditionRateRatio) as abap.dec(24,2)) 

   else cast('0.00' as abap.dec(24,2))                     end as nd_igst_rate,
   
   
   
    
    B.AccountKeyForGLAccount,
    B.VATConditionType
   
} where ( B.AccountKeyForGLAccount = 'JIC' 
       or B.AccountKeyForGLAccount = 'JII' 
       or B.AccountKeyForGLAccount = 'JIM'
       or B.VATConditionType = 'JICN'
//       or B.VATConditionType = 'JISN'
       or B.VATConditionType = 'JIIN' )
