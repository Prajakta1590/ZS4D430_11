@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 128'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_CAST_128
  as select from /dmo/carrier
{
  key carrier_id as CarrierId,
      'ABCDE'    as Demo_1,
      '1234'     as Demo_2,
      1          as Demo_3,  
      -1         as Demo_4,
      123        as Demo_5,
      123456     as Demo_6,
      cast( 12.34 as abap.dec( 7,2 ) )      as Demo_7
//      `ABCDE`    as Demo_8   --Fehler keine Stringliterale
}
