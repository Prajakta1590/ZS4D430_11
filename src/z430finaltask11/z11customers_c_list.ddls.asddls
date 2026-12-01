@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'total revenue per customer'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11CUSTOMERS_C_LIST 
as select from z11cust_orders as orders
   inner join z11customers as cust
      on orders.customerid = cust.customerid
   and orders.customerid = cust.customerid
{
  key cust.customerid   as CustomerId,
      cust.first_name   as FirstName,
      cust.last_name    as LastName,
      cust.city         as City,
      @Semantics.amount.currencyCode: 'Currency'
      @DefaultAggregation: #SUM
      orders.amount      as Amount,
      orders.currency    as Currency
}
group by
  cust.customerid,
  cust.first_name,
  cust.last_name,
  cust.city,
  orders.amount,
  orders.currency
