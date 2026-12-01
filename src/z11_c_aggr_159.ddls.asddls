@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Abbildung 159'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_AGGR_159 as select from /dmo/connection
{
    carrier_id as CarrierId,
    max( distance ) as maximum,
    min( distance ) as minimum,
    sum( distance ) as total,
    count(*)   as count_all,
    count( distinct airport_from_id ) as count_dist,
    avg( distance as abap.fltp ) as avarage
    
}

group by carrier_id
