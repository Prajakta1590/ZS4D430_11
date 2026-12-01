@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 120'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_CONNECTION_120 as select from /DMO/I_Connection_R
{
  key AirlineID,
  key ConnectionID,
      min(_Flight.FlightDate)                                 as FirstFlightDate,
      min(_Flight[ OccupiedSeats > MaximumSeats].FlightDate ) as FirstOverbookedFlight

}
group by
  AirlineID,
  ConnectionID
