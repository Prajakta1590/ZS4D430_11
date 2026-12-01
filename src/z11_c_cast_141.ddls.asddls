@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Abbildung 141 Arithmetische Ausdrücke'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity Z11_C_CAST_141
  as select from Z00_R_Employee
{

  key EmployeeId,
      FirstName,
      LastName,
      LastChangedAt,
      
      --tstmp_add_seconds( tstmp, seconds, on_error ) 
     
      --tstmp_to_dats( tstmp, 
      --               time_zone, 
      --               client, 
      --               on_error )
      
      tstmp_to_dats(   cast( LastChangedAt as abap.dec(15,0)  ),
                       -- LastChangedAt,
                       cast(  'EST' as abap.char( 6  )    ),
                             $session.client  ,
                               'FAIL' )  as date_est,

      tstmp_to_tims(   cast( LastChangedAt as abap.dec(15,0)  ),
                       cast(  'EST' as abap.char( 6  )    ),
                             $session.client  ,
                               'FAIL' )  as time_est,


      tstmp_to_tims(   cast( LastChangedAt as abap.dec(15,0)  ),
                        cast(  'CET' as abap.char( 6  )    ),
                              $session.client  ,
                                'FAIL' ) as time_cet,

      $session.user                      as UserName,
      $session.user_timezone             as Time_Zone,
      $session.system_date               as SystemDate,
      $session.client     as Demo



}
