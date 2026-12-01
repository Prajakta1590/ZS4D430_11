@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'RAP Order View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZR_11CUST_ORDERS as select from  z11cust_orders
  association to parent ZR_11CUSTOMERS as _Customer
    on $projection.CustomerId = _Customer.CustomerId
   
{
  key orderid    as OrderId,
      customerid as CustomerId,
      @Semantics.amount.currencyCode: 'Currency'
      amount     as Amount,
      currency   as Currency,
      /* Parent Association */
       @Semantics.systemDateTime.localInstanceLastChangedAt: true
local_last_changed_at as LocalLastChangedAt,
      _Customer
 

    
}
