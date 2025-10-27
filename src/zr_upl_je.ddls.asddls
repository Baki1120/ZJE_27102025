@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Upload Journal Entry'
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZR_UPL_JE
  as select from ztb_upl_je as File

  composition [0..*] of ZR_JE_H          as _JournalEntryHeader
  composition [0..*] of ZR_JE_FILES      as _JournalEntryAttachment
  association [0..1] to ZI_STA_UPLOAD_VH as _OverallStatus on  $projection.Status      = _OverallStatus.Status
                                                           and _OverallStatus.language = $session.system_language

  association [0..1] to ZI_USR_UPLOAD_VH as _BusinessUser  on  $projection.EndUser = _BusinessUser.BusinessPartner
{

  key File.uuid                  as UuidUpl,
  key File.end_user              as EndUser,
  key File.cnt                   as Cnt,
      File.status                as Status,
      File.lines                 as Lines,
      case File.status
        when 'P' then 2 //Yellow
        when 'S' then 3 //Green
        when 'D' then 3 //Green
        when 'F' then 1 //Red
        when 'C' then 3 //Green
        when 'N' then 0
        else 0 end      //Gray
                                 as Criticality,
      @Semantics.largeObject: { mimeType: 'Mimetype',
                                fileName: 'Filename',
                                contentDispositionPreference: #INLINE }
      File.attachment            as Attachment,
      @Semantics.mimeType: true
      File.mimetype              as Mimetype,
      File.filename              as Filename,
      @Semantics.user.createdBy: true
      File.created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      File.created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      File.local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      File.local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      File.last_changed_at       as LastChangedAt,
      _JournalEntryHeader,
      _JournalEntryAttachment,
      _OverallStatus,
      _BusinessUser

}
