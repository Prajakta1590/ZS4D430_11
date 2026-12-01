@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Task 16'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_DEPARTMENTQUERY
  with parameters
    p_target_curr : /dmo/currency_code,
    @EndUserText.label: 'Date of evaluation'
    @Environment.systemField: #SYSTEM_DATE
    p_date        : abap.dats
     as select from     Z11_C_EmployeeQueryP(
                     p_target_curr: $parameters.p_target_curr,
                           p_date : $parameters.p_date ) as e
     right outer join Z11_R_DEPARTMENT                    
                          as d 
                          on e.DepartmentId = d.Id
{
     key d.Id,
      d.Description,
     avg( e.CompanyAffiliation as abap.dec(11,1) ) as AverageAffiliation,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      sum( e.AnnualSalaryConverted )                as TotalSalary,
      e.CurrencyCode
}
group by
  d.Id,
  d.Description,
  e.CurrencyCode
