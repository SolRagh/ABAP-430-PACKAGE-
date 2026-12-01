@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'Z13CUSTOMERS'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_13CUSTOMERS
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_13CUSTOMERS
  association [1..1] to ZR_13CUSTOMERS as _BaseEntity on $projection.CUSTOMERID = _BaseEntity.CUSTOMERID
{
  key Customerid,
  FirstName,
  LastName,
  City,
  Street,
  PostalCode,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LocalLastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  ZzEmail,
  ZzPhone,
  _BaseEntity
}
