@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for GST GL'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zcds_pur_gst_gl as select from ztb_pur_gst_gl

{
    key ser_no as SerNo,
    gst_gl as GstGl,
    gl_des as GlDes
  
}
