@AbapCatalog: {
   dataMaintenance: #RESTRICTED,
    viewEnhancementCategory: [#PROJECTION_LIST],
    extensibility.dataSources: [ 'CUSTOMER' ]
   
}
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'ccustomers CDS View'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity Z13CUSTOMERS_R as select from z13customers as CUSTOMER

{
    key customerid as Customerid,
    first_name as firstName,
    last_name as lastName,
    city as City,
    street as Street,
    postal_code as PostalCode
   
   
}
