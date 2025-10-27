@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Status Value Help'
@Search.searchable: true
define view entity ZI_STA_UPLOAD_VH
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name: 'ZSTATUS_UPLOAD' )
{
      @UI.lineItem: [{ position: 10, importance: #HIGH }]
      @UI.hidden: true
  key domain_name,
      @UI.hidden: true
      @UI.lineItem: [{ position: 20, importance: #MEDIUM }]
  key value_position,
      @UI.lineItem: [{ position: 30, importance: #MEDIUM }]
      @Semantics.language: true
  key language,
      @Search.defaultSearchElement: true
      @ObjectModel.text.element: ['Status']
      @UI.lineItem: [{ position: 40, importance: #HIGH, label: 'Status' }]
      @UI.identification: [{ label: 'Status' }]
      value_low as Status,
      @UI.lineItem: [{ position: 50, importance: #MEDIUM, label: 'Description' }]
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      @Semantics.text: true
      @EndUserText.label: 'Status'
      text      as description
}
