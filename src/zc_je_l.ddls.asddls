@EndUserText.label: 'Journal Entry Log'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@Metadata.allowExtensions: true
define view entity ZC_JE_L
  as projection on ZR_JE_L
{
      @Search.defaultSearchElement: true
  key UuidLog,
      Belnr,
      @ObjectModel.text.element: [ 'StatusText' ]
      Status,
      @UI.hidden: true
      @Semantics.text: true
      _OverallStatusText.description as StatusText,
      Criticality,
      MessageId,
      MessageDes,
      UuidH,
      UuidUpl,
      EndUser,
      Cnt,
      CreatedBy,
      CreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      /* Associations */
      _File               : redirected to ZC_UPL_JE,
      _JournalEntryHeader : redirected to parent ZC_JE_H


}
