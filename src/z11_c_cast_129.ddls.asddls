@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Abbildung 129,130 Typkonvertierung'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity Z11_C_CAST_129
  as select from /dmo/flight
{
  key carrier_id                                 as CarrierId,
  key connection_id                              as ConnectionId,
  key flight_date                                as FlightDate,

      '12345'                                    as numc5,  //Implizit
      'ABCDE'                                    as char5,  //Implizit
      123.45                                     as fltp_1, //Implizit
      cast( '20250410'  as abap.char( 8 )    )   as char8,
      cast( '20250410'  as abap.int4    )        as int4,
      cast( '20250410'  as abap.dec( 10,2 )    ) as dec_10_2,
      cast( '20250410'  as abap.fltp    )        as fltp_2,
      cast( '20250410'  as abap.dats    )        as dats,
      cast(  123456.2 as abap.dec( 12,2 ) )      as demo_01,
      cast(  123.2 as z00dec72 )                 as demo_02,

      cast( '20250410'  as /dmo/flight_date   )  as fldate,
      
      cast( '20250410'  as /dmo/travel_id    ) as travelid_1,                  -- Fall 1
      cast( '20250410'  as /dmo/travel_id  preserving type  ) as travelid_2,   -- Fall 2
            '20250410'  as travelid_3,                                         -- Fall 3  

      20250410                                   as demo_03,
      cast( seats_max as abap.fltp )             as demo_04,
      cast( seats_max as abap.dec( 12, 2 ) )     as demo_05,
      seats_max                                  as demo_06


}
