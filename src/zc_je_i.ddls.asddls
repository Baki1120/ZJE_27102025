@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Journal Entry Item'

@Metadata.allowExtensions: true

@Search.searchable: true

define view entity ZC_JE_I
  as projection on ZR_JE_I

{
      @Search.defaultSearchElement: true
  key UUIDI,

      Id,
      Hkont,
      // Add new fiedls
      GrantID,
      BudgetCategoryID,
      SubProjectCode,
      SubBudgetCategoryID,
      DocumentDate,
      PostingDate,
      SponsoredClass,
      ///////////////////////////////////////////////////////////////////
      Sgtxt,
      Wrsol,
      Wrhab,
      Dmbtr,
      Dmbe2,

      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_CurrencyStdVH', element: 'Currency' },
                                            useForValidation: true } ]
      Waers,

      Mwskz,
      Txjcd,
      Kostl,
      Prctr,
      Aufnr,
      PsPosid,
      Valut,
      Hbkid,
      Hktid,
      Zuonr,
      Vbund,
      Segment,
      ProfKndnr,
      ProfArtnr,
      ProfKunre,
      UUIDH,
      UuidUpl,
      EndUser,
      Cnt,
      //      CreatedBy,
      //      CreatedAt,
      //      LocalLastChangedBy,
      //      LocalLastChangedAt,
      //      LastChangedAt,
      /* Associations */
      _File               : redirected to ZC_UPL_JE,
      _JournalEntryHeader : redirected to parent ZC_JE_H
}
