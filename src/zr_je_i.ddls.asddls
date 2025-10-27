@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Journal Entry Item'
define view entity ZR_JE_I
  as select from ztb_je_i as JournalEntryItem
  association        to parent ZR_JE_H as _JournalEntryHeader on  $projection.UUIDH = _JournalEntryHeader.UUIDH
  association [0..1] to ZR_UPL_JE      as _File               on  $projection.UuidUpl = _File.UuidUpl
                                                              and $projection.EndUser = _File.EndUser
                                                              and $projection.Cnt     = _File.Cnt

{

  key JournalEntryItem.uuid_i                as UUIDI,
      JournalEntryItem.id                    as Id,
      JournalEntryItem.hkont                 as Hkont,
      //Add new fiedls
      JournalEntryItem.grantid               as GrantID,
      JournalEntryItem.budgetcategoryid      as BudgetCategoryID,
      JournalEntryItem.subprojectcode        as SubProjectCode,
      JournalEntryItem.subbudgetcategoryid   as SubBudgetCategoryID,
      JournalEntryItem.documentdate          as DocumentDate,
      JournalEntryItem.postingdate           as PostingDate,
      JournalEntryItem.sponsoredclass        as SponsoredClass,
      ///////////////////////////////////////////////////////////////////
      JournalEntryItem.sgtxt                 as Sgtxt,
      JournalEntryItem.wrsol                 as Wrsol,
      JournalEntryItem.wrhab                 as Wrhab,
      JournalEntryItem.dmbtr                 as Dmbtr,
      JournalEntryItem.dmbe2                 as Dmbe2,
      JournalEntryItem.waers                 as Waers,
      JournalEntryItem.mwskz                 as Mwskz,
      JournalEntryItem.txjcd                 as Txjcd,
      JournalEntryItem.kostl                 as Kostl,
      JournalEntryItem.prctr                 as Prctr,
      JournalEntryItem.aufnr                 as Aufnr,
      JournalEntryItem.ps_posid              as PsPosid,
      JournalEntryItem.valut                 as Valut,
      JournalEntryItem.hbkid                 as Hbkid,
      JournalEntryItem.hktid                 as Hktid,
      JournalEntryItem.zuonr                 as Zuonr,
      JournalEntryItem.vbund                 as Vbund,
      JournalEntryItem.segment               as Segment,
      JournalEntryItem.prof_kndnr            as ProfKndnr,
      JournalEntryItem.prof_artnr            as ProfArtnr,
      JournalEntryItem.prof_kunre            as ProfKunre,
      JournalEntryItem.uuid_h                as UUIDH,
      JournalEntryItem.uuid_upl              as UuidUpl,
      JournalEntryItem.end_user              as EndUser,
      JournalEntryItem.cnt                   as Cnt,
      @Semantics.user.createdBy: true
      JournalEntryItem.created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      JournalEntryItem.created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      JournalEntryItem.local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      JournalEntryItem.local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      JournalEntryItem.last_changed_at       as LastChangedAt,
      _JournalEntryHeader,
      _File


}
