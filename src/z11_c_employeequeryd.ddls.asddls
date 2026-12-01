@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Pathausdrücke Übung 12'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z11_C_EMPLOYEEQUERYd
  as select from Z00_R_Employee
//  as select from $parameters.table
{
  key EmployeeId,
      FirstName,
      LastName,
      DepartmentId,
      _Department.Description                      as DepartmentDescription,

        --concat_with_space( arg1, arg2, space_cnt )
        
        @EndUserText.label: 'Assistant Name'
        concat_with_space( _Department._Assistant.FirstName, _Department._Assistant.LastName, 1 ) as AssistantName ,

//      _Department._Assistant.LastName              as AssistantName,

      @EndUserText.label: 'Employee Role'
      @EndUserText.quickInfo: 'Employee Role Details'
      case EmployeeId when _Department.HeadId then 'H'
                      when _Department.AssistantId then 'A'
      else ' '
      end                                          as EmployeeRole,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      AnnualSalary,


      @EndUserText.label: 'MonthlySalary'
      @EndUserText.quickInfo:'MonthlySalary Details'
      @Semantics.amount.currencyCode: 'CurrencyCode'
      cast( ( cast( AnnualSalary as abap.fltp  )    / 12.0 )  as abap.curr( 15, 2 )   ) as MonthlySalary,
      CurrencyCode, 


              --currency_conversion( amount => amount, 
              --            source_currency => source_currency, 
              --            target_currency => target_currency, 
              --         exchange_rate_date => exchange_rate_date )




      @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
      currency_conversion( amount => AnnualSalary, 
                  source_currency => CurrencyCode, 
                  target_currency => $projection.CurrencyCodeUSD, 
               exchange_rate_date => $session.system_date, 
                  error_handling  => 'SET_TO_NULL' ) as AnnualSalaryConverted,


      

      @EndUserText.label: 'Monthly Salary Converted'
      @EndUserText.quickInfo:'MonthlySalary Details Converted'
      @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
      cast( ( cast( $projection.AnnualSalaryConverted as abap.fltp  )    / 12.0 )  as abap.curr( 15, 2 )   ) as MonthlySalaryConverted,
       

      cast( 'USD'  as  /dmo/currency_code ) as CurrencyCodeUSD,  


      --dats_days_between( date1, date2 )
      --division( arg1, arg2, dec )
      @EndUserText.label: 'Company Affiliation'
      division( dats_days_between( EntryDate, $session.system_date ), 365, 1 ) as CompanyAffiliation,
      


      /* Associations */
      _Department     
}
