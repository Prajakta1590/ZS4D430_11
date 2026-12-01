//@AbapCatalog.dataMaintenance: #RESTRICTED
//@AbapCatalog.viewEnhancementCategory: [#NONE]
@AbapCatalog:{
                  dataMaintenance: #RESTRICTED,
                  viewEnhancementCategory: [#NONE]
                  }
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Employee (Entity)'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    
              
                              serviceQuality: #D,
                              sizeCategory: #M,
                              dataClass: #MASTER
                           }
              

define view entity Z11_Employee
  as select from /lrn/employ_dep
  {
    key employee_id           as EmployeeId,
        first_name            as FirstName,
        @EndUserText.label: 'Name Task 8'      
        @EndUserText.quickInfo: 'Name Quick'

        
        last_name             as LastName,
        birth_date            as BirthDate,
        entry_date            as EntryDate,
        department_id         as DepartmentId,
        @Semantics.amount.currencyCode: 'CurrencyCode'
      @EndUserText.label: 'AnnualSalary Task 8'
           annual_salary as AnnualSalary,
            @EndUserText.label: 'Currency Key Task 8'
           currency_code as CurrencyCode,
        created_by            as CreatedBy,
        created_at            as CreatedAt,
        local_last_changed_by as LocalLastChangedBy,
        local_last_changed_at as LocalLastChangedAt,
        last_changed_at       as LastChangedAt
  }
