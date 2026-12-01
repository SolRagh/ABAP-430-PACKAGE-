//@AbapCatalog.dataMaintenance: #RESTRICTED
//@AbapCatalog.viewEnhancementCategory: [#NONE]
@AbapCatalog: {
    dataMaintenance: #RESTRICTED,
    viewEnhancementCategory: [#PROJECTION_LIST],
    extensibility.dataSources: [ 'Employee' ],
     extensibility.elementSuffix: 'ZEM'
  }
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Mitarbeiter'
@Metadata.ignorePropagatedAnnotations: true

 @ObjectModel.usageType.serviceQuality: #D
 @ObjectModel.usageType.sizeCategory: #M
 @ObjectModel.usageType.dataClass: #MASTER
define view entity Z13_R_EmployeeA as select from z13employ as Employee
association [1..1] to z13_R_DEPARTMENT as _Department
on $projection.DepartmentId = _Department.Id
{
    key employee_id as EmployeeId,
    first_name as FirstName,
    last_name as LastName,
    birth_date as BirthDate,
    entry_date as EntryDate,
    /* start suppress warning shlporigin_not_inherited */
    department_id as DepartmentId,
    /* end suppress warning shlporigin_not_inherited */
    @Semantics.amount.currencyCode: 'CurrencyCode'
    @EndUserText.label: 'AnnualSalary Übung 8'
   annual_salary as AnnualSalary,
   @EndUserText.label: 'CurrencyCode Übung 8'
   currency_code as CurrencyCode,
    created_by as CreatedBy,
    created_at as CreatedAt,
    local_last_changed_by as LocalLastChangedBy,
    local_last_changed_at as LocalLastChangedAt,
    last_changed_at as LastChangedAt,
    _Department
}
