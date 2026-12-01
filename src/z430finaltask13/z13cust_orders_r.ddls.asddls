@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CUST_ORDERS CDS View'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z13CUST_ORDERS_R
with parameters p_customerid : /dmo/customer_id
  as select from z13cust_orders
  association [1..1] to Z13CUSTOMERS_R as _customer on $projection.Customerid = _customer.Customerid
{
  key orderid    as Orderid,
  @EndUserText.label: 'Customerid'
      customerid as Customerid,
      @Semantics.amount.currencyCode: 'Currency'
      @EndUserText.label: 'Amount'
      amount     as Amount,
      currency   as Currency,
      _customer
}where customerid =$parameters.p_customerid
