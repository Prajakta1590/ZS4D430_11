@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 132'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_CASE_132 as select from /dmo/customer
{
             title,
             case title
               when 'Mr.' then 'Mister'
               when 'Mrs.' then 'Misses'
                else   ' '
           end as title_long
}
