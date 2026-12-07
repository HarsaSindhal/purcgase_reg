@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for TDS GL'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zcds_pur_tds_gl as select from ztb_pur_tds_gl
{
    key ser_no as SerNo,
    tds_gl as TdsGl,
    gl_des as GlDes
}
