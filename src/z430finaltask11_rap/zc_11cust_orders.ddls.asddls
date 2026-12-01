@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Order App Projection'
@Metadata.allowExtensions: true
define view entity ZC_11CUST_ORDERS
  as projection on ZR_11CUST_ORDERS
{
  key OrderId,
      CustomerId,
      Amount,
      Currency,
      LocalLastChangedAt,

      /* Redirect parent association to projection root */
      _Customer : redirected to parent ZC_11CUSTOMERS
}
