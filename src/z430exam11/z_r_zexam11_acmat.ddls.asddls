@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Stock per Warehouse in M3'
@Metadata.ignorePropagatedAnnotations: true
define view entity z_r_zexam11_acmat as select from zexam11_acmat

{
  key factory_warehouse      as FactoryWarehouse,

      @Semantics.quantity.unitOfMeasure: 'UnitMeas'
      sum( quant_warehouse ) as TotalQuantityM3,

      unit_meas              as UnitMeas
}
where
  unit_meas = 'M3'
group by
  factory_warehouse,
  unit_meas
