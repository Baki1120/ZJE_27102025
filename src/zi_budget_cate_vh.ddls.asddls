@EndUserText.label: 'Search help of GL Account'
@ObjectModel: {
    query: {
        implementedBy: 'ABAP:ZCL_GET_BUDGET'
    }
}

@UI: {
  headerInfo: {
    typeName: 'GL Account',
    typeNamePlural: 'GL Account'
  }
}
define custom entity ZI_BUDGET_CATE_VH
{

      @UI.facet       : [
          {
            id        :  'ValueHelp',
            purpose   :  #STANDARD,
            type      :  #IDENTIFICATION_REFERENCE,
            label     :  'GL Account',
            position  : 10 }
        ]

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
