@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root CDS View Entity'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_EXAM11_ACMAT as select from zexam11_acmat

{
    
   
 key matid                 as MatId,
      factory_warehouse     as FactoryWarehouse,
      @Semantics.quantity.unitOfMeasure: 'UnitMeas'
      quant_warehouse       as QuantWarehouse,
      unit_meas             as UnitMeas,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt
}
