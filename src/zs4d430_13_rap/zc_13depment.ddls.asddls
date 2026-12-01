@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'Z13DEPMENT'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_13DEPMENT
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_13DEPMENT
  association [1..1] to ZR_13DEPMENT as _BaseEntity on $projection.ID = _BaseEntity.ID
{
  key ID,
  Description,
  HeadID,
  AssistantID,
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
  _BaseEntity
}
