@AbapCatalog: {
   dataMaintenance: #RESTRICTED,
    viewEnhancementCategory: [#PROJECTION_LIST],
    extensibility.dataSources: [ 'Employee' ],
    extensibility.elementSuffix: 'ZEM'
}
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'EMPLOYEEQUERY'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z13_C_EMPLOYEEQUERYP
with parameters
p_target_curr : /dmo/currency_code,

@Environment.systemField: #SYSTEM_DATE
      p_date        : abap.dats
  as select from Z13_R_EmployeeA as Employee
{
  key EmployeeId,
      FirstName,
      LastName,
      DepartmentId,
      _Department.Description                                                                     as DepartmentDescription,
      
      concat_with_space(  _Department._Assistant.LastName , _Department._Assistant.FirstName, 1 ) as AssistantName,
     
      division( dats_days_between( EntryDate, $parameters.p_date ), 365, 1 )                    as CompanyAffiliation,
      case EmployeeId
          when _Department.HeadId      then 'H'
          when _Department.AssistantId then 'A'
          else ' '
          end                                                                                     as EmployeeRole,
           @Semantics.amount.currencyCode: 'CurrencyCode'
          AnnualSalary,
      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      currency_conversion( amount => AnnualSalary,
      source_currency => CurrencyCode,
      target_currency => $projection.CurrencyCode,
      exchange_rate_date => $parameters.p_date,
      error_handling => 'SET_TO_NULL' )                                                as AnnualSalaryConverted,
      
      
      @Semantics.amount.currencyCode: 'CurrencyCode'
      cast($projection.AnnualSalaryConverted as abap.fltp ) / 12.0                                as MonthlySalaryConverted,
      //    CurrencyCode,
// cast('USD' as /dmo/currency_code )                                                                   as CurrencyCodeUSD,
$parameters.p_target_curr as CurrencyCode,
      /* Associations */
      _Department
}
