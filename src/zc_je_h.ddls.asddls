@AccessControl.authorizationCheck: #NOT_REQUIRED

@EndUserText.label: 'Journal Entry Header'

@Metadata.allowExtensions: true

@Search.searchable: true

define view entity ZC_JE_H
  as projection on ZR_JE_H

{
      @Search.defaultSearchElement: true
  key UUIDH,

      Id,
      JENumber,
      Fiscalyear,

      @ObjectModel.text.element: [ 'StatusText' ]
      Status,

      Reason,

      @Semantics.text: true
      @UI.hidden: true
      _OverallStatusText.description as StatusText,

      Criticality,
      Bukrs,
      Blart,
      Bldat,
      Budat,
      Monat,
      Bktxt,

      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_CurrencyStdVH', element: 'Currency' },
                                            useForValidation: true } ]
      Waers,
      Url,
      Ldgrp,
      KursfExt,
      Wwert,
      Xblnr,
      PargbHdr,
      Fulfilldate,
      Xmwst,
      UuidUpl,
      EndUser,
      Cnt,
      TotalCredit,
      TotalDebit,
      //      Filename,
      //      CreatedBy,
      //      CreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      /* Associations */
      _File             : redirected to parent ZC_UPL_JE,
      _JournalEntryItem : redirected to composition child ZC_JE_I,
      _JournalEntryLog  : redirected to composition child ZC_JE_L
}
