@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Kundenstamm (Projektion)'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_CUSTOMER1 as select from Z00_R_CUSTOMER1
{
    key Customerid,
    FirstName,
    LastName,
    City,
    Street,
    Postcode,
    /* Associations */
    _Orders,
    _Orders.Orderid as OrderId,
    _Orders.Amount  as OrderAmount
}
