@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'CDS View – Customers (Basic) final task'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11CUSTOMERS_R as select from z11customers
{
key customerid   as CustomerId,
      first_name   as FirstName,
      last_name    as LastName,
      city         as City,
      street       as Street,
      postcode     as Postcode
    
}
