@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Journal Entry Header'
@UI.createHidden: true
define view entity ZR_JE_H
  as select from ztb_je_h as JournalEntryHeader
  composition [0..*] of ZR_JE_I    as _JournalEntryItem
  composition [0..*] of ZR_JE_L    as _JournalEntryLog
  association        to parent ZR_UPL_JE  as _File       on  $projection.UuidUpl = _File.UuidUpl
                                                         and $projection.EndUser = _File.EndUser
                                                         and $projection.Cnt     = _File.Cnt
  association [0..1] to ZJE_STA_VH as _OverallStatusText on  $projection.Status          = _OverallStatusText.Status
                                                         and _OverallStatusText.language = $session.system_language
{


  key JournalEntryHeader.uuid_h                as UUIDH,
      JournalEntryHeader.id                    as Id,
      JournalEntryHeader.bukrs                 as Bukrs,
      JournalEntryHeader.blart                 as Blart,
      JournalEntryHeader.bldat                 as Bldat,
      JournalEntryHeader.budat                 as Budat,
      JournalEntryHeader.monat                 as Monat,
      JournalEntryHeader.bktxt                 as Bktxt,
      JournalEntryHeader.waers                 as Waers,
      JournalEntryHeader.ldgrp                 as Ldgrp,
      JournalEntryHeader.kursf_ext             as KursfExt,
      JournalEntryHeader.wwert                 as Wwert,
      JournalEntryHeader.xblnr                 as Xblnr,
      JournalEntryHeader.pargb_hdr             as PargbHdr,
      JournalEntryHeader.fulfilldate           as Fulfilldate,
      JournalEntryHeader.xmwst                 as Xmwst,
      JournalEntryHeader.belnr                 as JENumber,
      JournalEntryHeader.gjahr                 as Fiscalyear,
      JournalEntryHeader.status                as Status,
      JournalEntryHeader.reason                as Reason,
      //    JournalEntryHeader.log                   as Log,
      case JournalEntryHeader.status
        when ' ' then 2 //Yellow
        when 'U' then 3 //Green
        when 'S' then 3 //Green
        when 'F' then 1 //Red
        when 'R' then 1 //Red
        when 'A' then 3 //Green
        when 'O' then 0 //Gray
        else 0 end      //Gray
                                               as Criticality,
      JournalEntryHeader.uuid_upl              as UuidUpl,
      JournalEntryHeader.end_user              as EndUser,
      JournalEntryHeader.cnt                   as Cnt,
      JournalEntryHeader.filename              as Filename,
      JournalEntryHeader.manual                as Manual,
      JournalEntryHeader.url                   as Url,
      @Semantics.amount.currencyCode: 'Waers'
      total_debit                              as TotalDebit,
      @Semantics.amount.currencyCode: 'Waers'
      total_credit                             as TotalCredit,
      @Semantics.user.createdBy: true
      JournalEntryHeader.created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      JournalEntryHeader.created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      JournalEntryHeader.local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      JournalEntryHeader.local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      JournalEntryHeader.last_changed_at       as LastChangedAt,
      _File,
      _JournalEntryItem,
      _JournalEntryLog,
      _OverallStatusText

}
