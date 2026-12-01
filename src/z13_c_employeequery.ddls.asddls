@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'EMPLOYEEQUERY'
@Metadata.ignorePropagatedAnnotations: true
define view entity z13_C_EMPLOYEEQUERY
  as select from Z13_R_EmployeeA
{
  key EmployeeId,
      FirstName,
      LastName,
      DepartmentId,
      _Department.Description                                                                     as DepartmentDescription,
      @EndUserText.label: 'AssistantName'
      concat_with_space(  _Department._Assistant.LastName , _Department._Assistant.FirstName, 1 ) as AssistantName,
     
      division( dats_days_between( EntryDate, $session.system_date ), 365, 1 )                    as CompanyAffiliation,
      case EmployeeId
          when _Department.HeadId      then 'H'
          when _Department.AssistantId then 'A'
          else ' '
          end                                                                                     as EmployeeRole,
           @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
          AnnualSalary,
      @EndUserText.label: 'Annual Salary'
      @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
      currency_conversion( amount => AnnualSalary,
      source_currency => CurrencyCode,
      target_currency => $projection.CurrencyCodeUSD,
      exchange_rate_date => $session.system_date,
      error_handling => 'SET_TO_NULL' )                                                as AnnualSalaryConverted,
      
      @EndUserText.label: 'Monthly Salary'
      @Semantics.amount.currencyCode: 'CurrencyCodeUSD'
      cast($projection.AnnualSalaryConverted as abap.fltp ) / 12.0                                as MonthlySalaryConverted,
      //    CurrencyCode,
 cast('USD' as /dmo/currency_code )                                                                   as CurrencyCodeUSD,
      /* Associations */
      _Department
}
