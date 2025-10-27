@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@EndUserText.label: 'GL Account Value Help'
define view entity ZI_GLSTDVH
  as select from ztb_gl_mapping
{
      @UI.hidden: true
  key sap_uuid,
      @UI.lineItem: [{ position: 10, importance: #HIGH }]
      @Search.defaultSearchElement: true
      @EndUserText.label: 'Budget category'
      budgetcategory,
      @UI.lineItem: [{ position: 20, importance: #MEDIUM }]
      @EndUserText.label: 'Sponsored Class'
      sponsoredclass,
      @UI.lineItem: [{ position: 30, importance: #MEDIUM }]
      @EndUserText.label: 'Company Code'
      glaccount_bukrs,
      @UI.lineItem: [{ position: 40, importance: #HIGH }]
      @EndUserText.label: 'GL Account'
      glaccount_saknr
}
where
  active = 'X';
