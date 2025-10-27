@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Journal Entry Attachment'
@Metadata.allowExtensions: true
@Search.searchable: true

define view entity ZC_JE_FILES
  as projection on ZR_JE_FILES

{
      @Search.defaultSearchElement: true
  key UuidFiles,
      Attachment,
      Mimetype,
      @Semantics.text: true
      Filename,
      UuidUpl,
      EndUser,
      Cnt,
      LastChangedAt,
      LocalLastChangedAt,
      /* Associations */
      _File : redirected to parent ZC_UPL_JE
}
