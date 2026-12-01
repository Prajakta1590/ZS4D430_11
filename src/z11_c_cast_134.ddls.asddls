@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Abbildung 134 Arithmetische Ausdrücke'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity Z11_C_CAST_134
  as select from /dmo/flight
{
  key carrier_id                                                                                                                       as CarrierId,
  key connection_id                                                                                                                    as ConnectionId,
  key flight_date                                                                                                                      as FlightDate,

      seats_max - seats_occupied                                                                                                       as seats_free,
      ( cast( seats_occupied as abap.fltp   ) *  100.0  ) /  ( cast( seats_max as abap.fltp    ) )                                     as percentage_fltp,

      cast( ( cast( seats_occupied as abap.fltp   ) *  100.0  ) /  ( cast( seats_max as abap.fltp    ) ) as abap.dec( 10, 2 )        ) as percentage_dec


}
