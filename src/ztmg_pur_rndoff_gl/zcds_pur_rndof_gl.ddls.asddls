@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for RoundOff GL'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zcds_pur_rndof_gl as select from ztb_pur_rndof_gl
{
    key ser_no as SerNo,
    rndof_gl as RndofGl,
    gl_des as GlDes
}
