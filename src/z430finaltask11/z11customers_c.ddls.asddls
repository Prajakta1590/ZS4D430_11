@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customers - Consumption View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z11CUSTOMERS_C 
as select from Z11CUSTOMERS_R
{
 key CustomerId,
      FirstName,
      LastName,
      City,
      Street,
      Postcode   
}
