@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'RAP Customer Root View'
define root view entity ZR_11CUSTOMERS
  as select from z11customers
  composition [0..*] of ZR_11CUST_ORDERS as _Orders
{
  key customerid as CustomerId,
      first_name as FirstName,
      last_name  as LastName,
      city       as City,
      street     as Street,
      postcode   as Postcode,
      zzemail    as Email,
      zzphone    as Phone,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
local_last_changed_at as LocalLastChangedAt,
@Semantics.systemDateTime.lastChangedAt: true
last_changed_at       as LastChangedAt,

      /* Composition Child */
      _Orders
}
