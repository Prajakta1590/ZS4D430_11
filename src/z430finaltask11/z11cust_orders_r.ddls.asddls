@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS View – Customer Orders (Basic) final task'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11CUST_ORDERS_R 
 with parameters p_customerid : abap.numc(10)
  as select from z11cust_orders
    association [1..1] to Z11CUSTOMERS_R as _Customer
    on $projection.CustomerId = _Customer.CustomerId
{
  key orderid    as OrderId,
      customerid as CustomerId,
      @Semantics.amount.currencyCode: 'Currency'
      amount     as Amount,
      currency   as Currency,
      /* Expose the association */
      _Customer  
}
where
  customerid = $parameters.p_customerid
