@EndUserText.label: 'Test GLAccount VH'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_TEST_GLMAPPING'
define custom entity ZI_TEST_VH
{

      @UI.lineItem    : [{ position: 10 }]
      @UI.selectionField      : [{position: 10}]
      @UI.identification      : [{position: 10}]
      @EndUserText    : {
          label       : 'GL Account',
          quickInfo   : 'GL Account'
      }
  key GLACCOUNT_SAKNR : abap.char( 10 );
      @UI.lineItem    : [{ position: 20 }]
      @UI.selectionField      : [{position: 20}]
      @UI.identification      : [{position: 20}]
      @EndUserText    : {
          label       : 'Grant ID',
          quickInfo   : 'Grant ID'
      }
      GRANT_ID        : abap.char( 20 );

      @UI.lineItem    : [{ position: 30 }]
      @UI.selectionField      : [{position: 30}]
      @UI.identification      : [{position: 30}]
      @EndUserText    : {
          label       : 'Budget Category',
          quickInfo   : 'Budget Category'
      }
      BUDGET_CATEGORY : abap.char( 4 );

      @UI.lineItem    : [{ position: 40 }]
      @UI.selectionField      : [{position: 40}]
      @UI.identification      : [{position: 40}]
      @EndUserText    : {
          label       : 'Sponsored Class',
          quickInfo   : 'Sponsored Class'
      }
      SPONSORED_CLASS : abap.char( 20 );

}
