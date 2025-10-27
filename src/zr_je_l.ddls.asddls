@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Journal Entry Log'
define view entity ZR_JE_L
  as select from ztb_je_log as JournalEntryLog
  association        to parent ZR_JE_H as _JournalEntryHeader on  $projection.UuidH = _JournalEntryHeader.UUIDH
  association [0..1] to ZR_UPL_JE      as _File               on  $projection.UuidUpl = _File.UuidUpl
                                                              and $projection.EndUser = _File.EndUser
                                                              and $projection.Cnt     = _File.Cnt
  association [0..1] to ZJE_STA_VH     as _OverallStatusText  on  $projection.Status          = _OverallStatusText.Status
                                                              and _OverallStatusText.language = $session.system_language

{

  key JournalEntryLog.uuid_log              as UuidLog,
      JournalEntryLog.belnr                 as Belnr,
      JournalEntryLog.status                as Status,
      case JournalEntryLog.status
        when ' ' then 2
        when 'S' then 3
        when 'U' then 3
        when 'A' then 3
        when 'R' then 1
        when 'F' then 1
        else 0 end                          as Criticality,
      JournalEntryLog.message_id            as MessageId,
      JournalEntryLog.message_des           as MessageDes,
      JournalEntryLog.uuid_h                as UuidH,
      JournalEntryLog.uuid_upl              as UuidUpl,
      JournalEntryLog.end_user              as EndUser,
      JournalEntryLog.cnt                   as Cnt,
      @Semantics.user.createdBy: true
      JournalEntryLog.created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      JournalEntryLog.created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      JournalEntryLog.local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      JournalEntryLog.local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      JournalEntryLog.last_changed_at       as LastChangedAt,
      _JournalEntryHeader,
      _File,
      _OverallStatusText


}
