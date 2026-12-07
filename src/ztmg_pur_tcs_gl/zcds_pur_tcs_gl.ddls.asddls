@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS For the Purchase Register TCS GL'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCDS_PUR_TCS_GL
  as select from ztb_pur_tcs_gl
{
  key ser_no     as SerNo,
      tcs_gl     as TcsGl,
      tcs_gl_des as TcsGlDes

}

