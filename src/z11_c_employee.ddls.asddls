@AbapCatalog: {
                dataMaintenance: #RESTRICTED,
                viewEnhancementCategory: [#NONE]
              }
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Task 09'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel: {
                usageType: {
                              serviceQuality: #D,
                              sizeCategory: #M,
                              dataClass: #MASTER
                           }
              }
define view entity Z11_C_Employee as select from Z11_R_EMPLOYEE
{
    key EmployeeId,
    FirstName,
    LastName,
    BirthDate,
    EntryDate,
    @Semantics.amount.currencyCode: 'CurrencyCode'
    AnnualSalary,
    CurrencyCode,
    CreatedBy,
    CreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    LastChangedAt
}
