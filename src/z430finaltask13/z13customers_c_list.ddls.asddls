@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: ' Liste der Umsätze pro Kunde'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z13CUSTOMERS_C_LIST
  as select from z13cust_orders
{
      @EndUserText.label: 'Customerid'
      customerid  as Customerid,
      @Semantics.amount.currencyCode: 'Currency'
      sum( amount ) as TotalAmount,
      currency    as Currency
}group by customerid,
currency
