@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'purchase register for freight condition'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zcds_pur_freight_condition
  as select from ztmg_pur_freight
{
  key ser_no         as SerNo,
      condition_type as ConditionType,
      condition_description as ConditionTypeDes
}
