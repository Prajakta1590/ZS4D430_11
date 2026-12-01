@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer App Projection'
@Metadata.allowExtensions: true
@Search.searchable: true
define root view entity ZC_11CUSTOMERS
  provider contract transactional_query
  as projection on ZR_11CUSTOMERS
{
  key CustomerId,

      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      FirstName,

      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      LastName,

      @Search.defaultSearchElement: true
      City,
      Street,
      Postcode,
      Email,
      Phone,
      LocalLastChangedAt,
LastChangedAt,

      /* Redirect composition to projection child */
      _Orders : redirected to composition child ZC_11CUST_ORDERS
}
