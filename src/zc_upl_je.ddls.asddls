@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
@EndUserText.label: 'Journal Entries'
@ObjectModel.semanticKey: [ 'EndUser', 'UuidUpl' ]
@Search.searchable: true
define root view entity ZC_UPL_JE
  provider contract transactional_query
  as projection on ZR_UPL_JE
{
      @Search.defaultSearchElement: true
  key UuidUpl,
      @Search.defaultSearchElement: true
      @ObjectModel.text.element: ['PersonFullName']
  key EndUser,
  key Cnt,
      Lines,
      @ObjectModel.text.element: ['OverallStatusText']
      Status,
      Criticality,
      @EndUserText.label: 'Status'
      @Semantics.text: true
      @UI.hidden: true
      _OverallStatus.description as OverallStatusText,
      @EndUserText.label: 'User name'
      @Semantics.text: true
      @UI.hidden: true
      _BusinessUser.FullName     as PersonFullName,
      Attachment,
      Mimetype,
      @Semantics.text: true
      Filename,
      LastChangedAt,
      LocalLastChangedAt,
      /* Associations */
      _JournalEntryHeader     : redirected to composition child ZC_JE_H,
      _JournalEntryAttachment : redirected to composition child ZC_JE_FILES,
      _OverallStatus,
      _BusinessUser

}
