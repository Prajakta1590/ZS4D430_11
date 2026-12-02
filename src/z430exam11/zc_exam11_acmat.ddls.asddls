@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define  root view entity ZC_EXAM11_ACMAT
  provider contract transactional_query as projection on ZR_EXAM11_ACMAT
{
      @Search.defaultSearchElement: true
  key MatId,
      @Search.defaultSearchElement: true
      FactoryWarehouse,
      @Semantics.quantity.unitOfMeasure: 'UnitMeas'
      QuantWarehouse,
      UnitMeas,
      LocalLastChangedAt,
      LastChangedAt
}
