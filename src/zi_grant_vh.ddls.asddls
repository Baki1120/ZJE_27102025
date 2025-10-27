@EndUserText.label: 'Grant Search Help'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_GRANT_VH'
define custom entity ZI_GRANT_VH
{

      @UI.lineItem        : [{ position: 10 }]
      @UI.selectionField  : [{position: 10}]
      @UI.identification  : [{position: 10}]
      @EndUserText        : {
          label           : 'Grant Id',
          quickInfo       : 'Grant Id'
      }
  key GrantID             : gm_grant_nbr;

      @UI.lineItem        : [{ position: 20 }]
      @UI.selectionField  : [{position: 20}]
      @UI.identification  : [{position: 20}]
      @EndUserText        : {
          label           : 'Grant Name',
          quickInfo       : 'Grant Name'
      }
      GrantName           : abap.char( 20 );

      @UI.lineItem        : [{ position: 30 }]
      @UI.selectionField  : [{position: 30}]
      @UI.identification  : [{position: 30}]
      @EndUserText        : {
          label           : 'Grant Sponsor',
          quickInfo       : 'Grant Sponsor'
      }
      GranteeMgmtSponsor  : abap.char( 10 );
      @UI.lineItem        : [{ position: 40 }]
      @UI.selectionField  : [{position: 40}]
      @UI.identification  : [{position: 40}]
      @EndUserText        : {
          label           : 'Sponsor Name',
          quickInfo       : 'Sponsor Name'
      }
      BusinessPartnerName : abap.char( 100 );
      @UI.lineItem        : [{ position: 50 }]
      @UI.selectionField  : [{position: 50}]
      @UI.identification  : [{position: 50}]
      @EndUserText        : {
          label           : 'Validity Start Date',
          quickInfo       : 'Validity Start Date'
      }
      ValidityStartDate   : abap.dats(8);
      @UI.lineItem        : [{ position: 60 }]
      @UI.selectionField  : [{position: 60}]
      @UI.identification  : [{position: 60}]
      @EndUserText        : {
          label           : 'Validity End Date',
          quickInfo       : 'Validity End Date'
      }
      ValidityEndDate     : abap.dats(8);

}
