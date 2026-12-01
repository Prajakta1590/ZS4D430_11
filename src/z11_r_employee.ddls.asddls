//@AbapCatalog.viewEnhancementCategory: [#NONE]
//@AccessControl.authorizationCheck: #NOT_REQUIRED
@AbapCatalog: {
    dataMaintenance: #RESTRICTED,
    viewEnhancementCategory: [#PROJECTION_LIST],
    extensibility.dataSources: [ 'Employee' ],
    extensibility.elementSuffix: 'ZEM'
 }
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Task 08'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel: {
                usageType: {
                              serviceQuality: #D,
                              sizeCategory: #M,
                              dataClass: #MASTER
                           }
              }
define view entity Z11_R_Employee
  as select from z11employ as Employee
  association [1..1]  to Z11_R_DEPARTMENT as _Department
  on $projection.DepartmentId = _Department.Id
{
  key employee_id           as EmployeeId,
      first_name            as FirstName,
      department_id          as DepartmentId,
      @EndUserText.label: 'Name Task 8'
      @EndUserText.quickInfo: 'Name Quick'
      last_name             as LastName,
      birth_date            as BirthDate,
      entry_date            as EntryDate,
   
      @Semantics.amount.currencyCode: 'CurrencyCode'
      @EndUserText.label: 'AnnualSalary Task 8'
      annual_salary         as AnnualSalary,
      @EndUserText.label: 'Currency Key Task 8'


      currency_code         as CurrencyCode,
      created_by            as CreatedBy,
      created_at            as CreatedAt,
      local_last_changed_by as LocalLastChangedBy,
      local_last_changed_at as LocalLastChangedAt,
      last_changed_at       as LastChangedAt,
       _Department
}
