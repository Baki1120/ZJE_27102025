@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Journal Entry Attachment'
define view entity ZR_JE_FILES
  as select from ztb_je_files as JournalEntryAttachment

  association to parent ZR_UPL_JE as _File on  $projection.UuidUpl = _File.UuidUpl
                                           and $projection.EndUser = _File.EndUser
                                           and $projection.Cnt     = _File.Cnt

{


  key JournalEntryAttachment.uuid_files            as UuidFiles,
      @Semantics.largeObject: { mimeType: 'Mimetype', fileName: 'Filename', contentDispositionPreference: #INLINE }
      JournalEntryAttachment.attachment            as Attachment,
      @Semantics.mimeType: true
      JournalEntryAttachment.mimetype              as Mimetype,
      JournalEntryAttachment.filename              as Filename,
      JournalEntryAttachment.uuid_upl              as UuidUpl,
      JournalEntryAttachment.end_user              as EndUser,
      JournalEntryAttachment.cnt                   as Cnt,
      @Semantics.user.createdBy: true
      JournalEntryAttachment.created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      JournalEntryAttachment.created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      JournalEntryAttachment.local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      JournalEntryAttachment.local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      JournalEntryAttachment.last_changed_at       as LastChangedAt,
      //Association
      _File
}
