@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 137'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_CAST_137
  as select from /dmo/flight
{
  key carrier_id                                                 as CarrierId,
  key connection_id                                              as ConnectionId,
  key flight_date                                                as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      price                                                      as Price,
      currency_code                                              as CurrencyCode,
      plane_type_id                                              as PlaneTypeId,
      seats_max                                                  as SeatsMax,
      seats_occupied                                             as SeatsOccupied,
      div( seats_occupied * 100 , $projection.SeatsMax )         as percentage_int,
      division( seats_occupied * 100 , $projection.SeatsMax, 2 ) as percentage_dec

}
