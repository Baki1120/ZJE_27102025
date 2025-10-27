CLASS lhc_JournalEntryHeader DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR JournalEntryHeader RESULT result.

    METHODS postData FOR MODIFY
      IMPORTING keys FOR ACTION JournalEntryHeader~postData RESULT result.

    METHODS rejectRequirement FOR MODIFY
      IMPORTING keys FOR ACTION JournalEntryHeader~rejectRequirement RESULT result.

    METHODS transferApprove FOR MODIFY
      IMPORTING keys FOR ACTION JournalEntryHeader~transferApprove RESULT result.

    METHODS postJE FOR DETERMINE ON SAVE
      IMPORTING keys FOR JournalEntryHeader~postJE.

    METHODS validateData FOR VALIDATE ON SAVE
      IMPORTING keys FOR JournalEntryHeader~validateData.
    METHODS reCalcTotalDebit FOR MODIFY
      IMPORTING keys FOR ACTION JournalEntryHeader~reCalcTotalDebit.
    METHODS reCalcTotalCredit FOR MODIFY
      IMPORTING keys FOR ACTION JournalEntryHeader~reCalcTotalCredit.
    METHODS setDefaultValues FOR DETERMINE ON MODIFY
      IMPORTING keys FOR JournalEntryHeader~setDefaultValues.
    METHODS Submit FOR MODIFY
      IMPORTING keys FOR ACTION JournalEntryHeader~Submit RESULT result.
    METHODS setItems FOR DETERMINE ON MODIFY
      IMPORTING keys FOR JournalEntryHeader~setItems.
    METHODS postJEManual FOR DETERMINE ON SAVE
      IMPORTING keys FOR JournalEntryHeader~postJEManual.
    METHODS batchStatus FOR DETERMINE ON MODIFY
      IMPORTING keys FOR JournalEntryHeader~batchStatus.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR JournalEntryHeader RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR JournalEntryHeader RESULT result.

    METHODS is_approve
      IMPORTING uuid_h            TYPE sysuuid_x16
                is_draft          TYPE abp_behv_flag
      RETURNING VALUE(is_approve) TYPE abap_bool.

    METHODS is_submit
      IMPORTING uuid_h           TYPE sysuuid_x16
                is_draft         TYPE abp_behv_flag
      RETURNING VALUE(is_submit) TYPE abap_bool.

    CONSTANTS c_submit  TYPE zsubmit  VALUE 'SUBMIT'.
    CONSTANTS c_approve TYPE zapprove VALUE 'APPROVE'.

ENDCLASS.


CLASS lhc_JournalEntryHeader IMPLEMENTATION.
  METHOD get_instance_features.
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         ALL FIELDS WITH
         CORRESPONDING #( keys )
         RESULT FINAL(lt_header)
         FAILED failed.

    result = VALUE #( FOR ls_header IN lt_header
                      ( %tky                      = ls_header-%tky
                        %action-postData          = COND #( WHEN (     ls_header-JENumber IS INITIAL
                                                                   AND ls_header-Status    = 'U' )
                                                              OR (     ls_header-Status    = 'F'
                                                                   AND ls_header-JENumber IS INITIAL )
                                                            THEN if_abap_behv=>fc-o-enabled
                                                            ELSE if_abap_behv=>fc-o-disabled )

                        %assoc-_JournalEntryItem  = if_abap_behv=>fc-o-enabled

                        %assoc-_JournalEntryLog   = if_abap_behv=>fc-o-disabled
                        %delete                   = COND #( WHEN ls_header-Status   IS INITIAL
                                                             AND ls_header-JENumber IS INITIAL
                                                            THEN if_abap_behv=>fc-o-enabled
                                                            ELSE if_abap_behv=>fc-o-disabled )

                        %action-Submit            = COND #( WHEN ls_header-JENumber IS INITIAL
                                                             AND ls_header-Status   IS INITIAL
                                                            THEN if_abap_behv=>fc-o-enabled
                                                            ELSE if_abap_behv=>fc-o-disabled )

                        %action-rejectRequirement = COND #( WHEN ls_header-Status    = 'U'
                                                             AND ls_header-JENumber IS INITIAL
                                                            THEN if_abap_behv=>fc-o-enabled
                                                            ELSE if_abap_behv=>fc-o-disabled )

                        %action-transferApprove   = COND #( WHEN ls_header-Status    = 'U'
                                                             AND ls_header-JENumber IS INITIAL
                                                            THEN if_abap_behv=>fc-o-enabled
                                                            ELSE if_abap_behv=>fc-o-disabled ) ) ).
  ENDMETHOD.

  METHOD postData.
    " Read changed data for action result
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         ALL FIELDS
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_header).

    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader BY \_File
         ALL FIELDS
         WITH CORRESPONDING #( lt_header )
         RESULT DATA(lt_file).

    IF lines( lt_header ) <= 0.
      LOOP AT keys ASSIGNING FIELD-SYMBOL(<f_key_valid>).

        APPEND VALUE #( %tky = <f_key_valid>-%tky ) TO failed-journalentryheader.

        APPEND VALUE #( %tky                 = <f_key_valid>-%tky
                        %msg                 = new_message( id       = 'ZJE_MSG'
                                                            number   = 001
                                                            severity = if_abap_behv_message=>severity-error )
                        %op-%action-postData = if_abap_behv=>mk-on )
               TO reported-journalentryheader.

      ENDLOOP.
    ELSE.

      GET TIME STAMP FIELD DATA(ts).

      IF lt_file[ 1 ]-Filename IS NOT INITIAL.
        MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
               ENTITY JournalEntryHeader
               UPDATE FIELDS ( Manual LastChangedAt Status )
               WITH VALUE #( FOR ls_header IN lt_header
                             ( %tky          = ls_header-%tky
                               Status        = 'S'
                               Manual        = ''
                               LastChangedAt = ts ) ).
      ELSE.
        MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
               ENTITY JournalEntryHeader
               UPDATE FIELDS ( Manual LastChangedAt Status )
               WITH VALUE #( FOR ls_header IN lt_header
                             ( %tky          = ls_header-%tky
                               Status        = 'S'
                               Manual        = 'X'
                               LastChangedAt = ts ) ).

      ENDIF.

    ENDIF.
  ENDMETHOD.

  METHOD rejectRequirement.
    DATA header_for_update TYPE TABLE FOR UPDATE zr_je_h.

    DATA(keys_valid) = keys.

    LOOP AT keys_valid ASSIGNING FIELD-SYMBOL(<f_key_valid>)
         WHERE %param-reason IS INITIAL.

      APPEND VALUE #( %tky = <f_key_valid>-%tky ) TO failed-journalentryheader.

      APPEND VALUE #( %tky                          = <f_key_valid>-%tky
                      %msg                          = new_message( id       = 'ZJE_MSG'
                                                                   number   = 003
                                                                   severity = if_abap_behv_message=>severity-warning )
                      %element-reason               = if_abap_behv=>mk-on
                      %op-%action-rejectrequirement = if_abap_behv=>mk-on )
             TO reported-journalentryheader.

      DELETE keys_valid.

    ENDLOOP.

    IF keys_valid IS INITIAL.
      RETURN.
    ENDIF.

    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         FIELDS ( Reason )
         WITH CORRESPONDING #( keys_valid )
         RESULT FINAL(lt_header).

    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<f_header>).

      APPEND VALUE #( %tky   = <f_header>-%tky
                      reason = keys_valid[ KEY id
                                           %tky = <f_header>-%tky ]-%param-reason
                      status = 'R' )
             TO header_for_update.

    ENDLOOP.

    " update reason & status
    MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
           ENTITY JournalEntryHeader
           UPDATE FIELDS ( Status Reason )
           WITH header_for_update.

    " Read changed data for action result
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         ALL FIELDS WITH
         CORRESPONDING #( lt_header )
         RESULT FINAL(lt_header_with_reason).

    result = VALUE #( FOR ls_header IN lt_header_with_reason
                      ( %tky   = ls_header-%tky
                        %param = ls_header ) ).

    DATA lt_create_je_l TYPE TABLE FOR CREATE zr_upl_je\\JournalEntryHeader\_JournalEntryLog.
    DATA lv_log_tabix   TYPE sy-tabix.
    GET TIME STAMP FIELD DATA(ts).

    LOOP AT lt_header_with_reason ASSIGNING FIELD-SYMBOL(<f_h_data>).

      lv_log_tabix = sy-tabix.
      TRY.
          DATA(lv_log_uuid) = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ).
        CATCH cx_uuid_error.
          ASSERT 1 = 2.
      ENDTRY.

      APPEND VALUE #(
          %is_draft = <f_h_data>-%is_draft
          uuidh     = <f_h_data>-uuidh
          %target   = VALUE #(
              ( %cid               = lv_log_uuid && lv_log_tabix
                %is_draft          = <f_h_data>-%is_draft
                uuidlog            = lv_log_uuid
                belnr              = ''
                Status             = 'R'
                MessageId          = '2'
                MessageDes         = |Journal entry rejected with reason { keys_valid[
                                                                               KEY id
                                                                               %tky = <f_h_data>-%tky ]-%param-reason }|
                UuidH              = <f_h_data>-uuidh
                UuidUpl            = <f_h_data>-UuidUpl
                EndUser            = <f_h_data>-EndUser
                Cnt                = <f_h_data>-Cnt
                createdby          = cl_abap_context_info=>get_user_technical_name( )
                createdat          = ts
                locallastchangedby = cl_abap_context_info=>get_user_technical_name( )
                locallastchangedat = ts
                lastchangedat      = ts ) ) )
             TO lt_create_je_l.
    ENDLOOP.

    IF lt_create_je_l IS NOT INITIAL.
      MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
             ENTITY JournalEntryHeader
             CREATE BY \_JournalEntryLog
             FIELDS ( UuidLog
                      Belnr
                      Status
                      MessageId
                      MessageDes
                      UuidH
                      UuidUpl
                      EndUser
                      Cnt
                      CreatedBy
                      CreatedAt
                      LocalLastChangedAt
                      LocalLastChangedBy
                      LastChangedAt )
             WITH lt_create_je_l
               " TODO: variable is assigned but never used (ABAP cleaner)
             FAILED DATA(lt_log_fail).
    ENDIF.
  ENDMETHOD.

  METHOD transferApprove.
    " Modify Header instance
    MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
           ENTITY JournalEntryHeader
           UPDATE FIELDS ( Status Reason )
           WITH VALUE #( FOR key IN keys
                         ( %tky   = key-%tky
                           Status = 'A'
                           Reason = ''  ) ).

    " Read changed data for action result
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         ALL FIELDS WITH
         CORRESPONDING #( keys )
         RESULT FINAL(lt_header).

    result = VALUE #( FOR ls_header IN lt_header
                      ( %tky   = ls_header-%tky
                        %param = ls_header ) ).

    DATA lt_create_je_l TYPE TABLE FOR CREATE zr_upl_je\\JournalEntryHeader\_JournalEntryLog.
    DATA lv_log_tabix   TYPE sy-tabix.
    GET TIME STAMP FIELD DATA(ts).

    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<f_h_data>).

      lv_log_tabix = sy-tabix.
      TRY.
          DATA(lv_log_uuid) = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ).
        CATCH cx_uuid_error.
          ASSERT 1 = 2.
      ENDTRY.
      APPEND VALUE #( %is_draft = <f_h_data>-%is_draft
                      uuidh     = <f_h_data>-uuidh
                      %target   = VALUE #( ( %cid               = lv_log_uuid && lv_log_tabix
                                             %is_draft          = <f_h_data>-%is_draft
                                             uuidlog            = lv_log_uuid
                                             belnr              = ''
                                             Status             = 'A'
                                             MessageId          = '1'
                                             MessageDes         = |Journal entry approved successfully.|
                                             UuidH              = <f_h_data>-uuidh
                                             UuidUpl            = <f_h_data>-UuidUpl
                                             EndUser            = <f_h_data>-EndUser
                                             Cnt                = <f_h_data>-Cnt
                                             createdby          = cl_abap_context_info=>get_user_technical_name( )
                                             createdat          = ts
                                             locallastchangedby = cl_abap_context_info=>get_user_technical_name( )
                                             locallastchangedat = ts
                                             lastchangedat      = ts ) ) )
             TO lt_create_je_l.
    ENDLOOP.

    IF lt_create_je_l IS NOT INITIAL.
      MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
             ENTITY JournalEntryHeader
             CREATE BY \_JournalEntryLog
             FIELDS ( UuidLog
                      Belnr
                      Status
                      MessageId
                      MessageDes
                      UuidH
                      UuidUpl
                      EndUser
                      Cnt
                      CreatedBy
                      CreatedAt
                      LocalLastChangedAt
                      LocalLastChangedBy
                      LastChangedAt )
             WITH lt_create_je_l
               " TODO: variable is assigned but never used (ABAP cleaner)
             FAILED DATA(lt_log_fail).
    ENDIF.
  ENDMETHOD.

  METHOD postJE.
    DATA ls_header_je TYPE zst_post_je_h.
    DATA lt_item_je   TYPE ztt_post_je_item.
    DATA ls_item_je   TYPE zst_post_je_item.
    DATA lv_cnt       TYPE i VALUE IS INITIAL.
    DATA ls_data_je   TYPE zst_je_res_data.
    DATA ls_temp_data TYPE zcl_get_jenumber=>ty_temp_data.

    " Read changed data for action result
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         ALL FIELDS WITH
         CORRESPONDING #( keys )
         RESULT DATA(lt_header).

    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader BY \_JournalEntryItem
         ALL FIELDS WITH
         CORRESPONDING #( lt_header )
         RESULT DATA(lt_items).

    IF lt_header IS INITIAL.
      RETURN.
    ELSE.
      CLEAR ls_data_je.
    ENDIF.

    " -------------------------------------------------------------------------------------------------------------------------------------------
    DATA(lo_post_je) = NEW zcl_enh_post_je( ).
    DATA lr_hkont TYPE RANGE OF hkont.
    DATA lr_grant TYPE RANGE OF I_GrantStdVH-GrantID.

    lr_hkont = VALUE #( ( sign = 'I' option = 'BT' low = '0010000000' high = '0039999999' ) ).
    lr_grant = VALUE #( ( sign = 'I' option = 'BT' low = '00000000000000000996' high = '00000000000000000999' ) ).

    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<f_header>)
         WHERE     Status    = 'S'
               AND Manual   <> 'X'
               AND JENumber IS INITIAL
               AND Filename IS NOT INITIAL.

      ls_header_je-OriginalReferenceDocumentType = |BKPFF|.
      ls_header_je-BusinessTransactionType       = |RFBU|.
      ls_header_je-CompanyCode                   = <f_header>-Bukrs.
      ls_header_je-AccountingDocumentType        = <f_header>-Blart.
      ls_header_je-DocumentReferenceID           = ||.
      ls_header_je-DocumentHeaderText            = <f_header>-Bktxt.
      ls_header_je-CreatedByUser                 = cl_abap_context_info=>get_user_technical_name( ).
      ls_header_je-DocumentDate                  = |{ <f_header>-Bldat+0(4) }-{ <f_header>-Bldat+4(2) }-{ <f_header>-Bldat+6(2) }|.
      ls_header_je-PostingDate                   = |{ <f_header>-Budat+0(4) }-{ <f_header>-Budat+4(2) }-{ <f_header>-Budat+6(2) }|.

      LOOP AT lt_items ASSIGNING FIELD-SYMBOL(<f_item>)
           WHERE uuidh = <f_header>-uuidh.

        ls_item_je-ReferenceDocumentItem = lv_cnt + 1.
        CONDENSE ls_item_je-ReferenceDocumentItem NO-GAPS.

        ls_item_je-GLAccount                   = <f_item>-Hkont.
        ls_item_je-CompanyCode                 = |1710|.
        ls_item_je-AmountInTransactionCurrency = COND #( WHEN <f_item>-Wrsol <> 0
                                                         THEN |{ <f_item>-Wrsol * -1 SIGN = LEFT }|
                                                         ELSE |{ <f_item>-Wrhab * 1  SIGN = LEFT }| ).

        ls_item_je-DebitCreditCode             = COND #( WHEN <f_item>-Wrsol <> 0
                                                         THEN |H|
                                                         ELSE |S| ).

        ls_item_je-DocumentItemText            = <f_item>-Sgtxt.
        ls_item_je-AccountAssignment-costcenter            = |0017100001|.
        ls_item_je-AccountAssignment-profitcenter          = |RCUH|.
        ls_item_je-AccountAssignment-segment               = |1000_A|.
        ls_item_je-AccountAssignment-wbselement            = |RCUH|.
        ls_item_je-AccountAssignment-functionalarea        = |RCUHFA|.
        ls_item_je-AccountAssignment-accountassignmenttype = |PR|.
        ls_item_je-AccountAssignment-fund                  = |RCUHEX|.

        IF     <f_item>-GrantID IN lr_grant
           AND <f_item>-Hkont   IN lr_hkont.
          ls_item_je-AccountAssignment-grantid = ''.
        ELSE.
          ls_item_je-AccountAssignment-grantid = <f_item>-GrantID.
        ENDIF.

        ls_item_je-AccountAssignment-subbudgetcategory = <f_item>-SubBudgetCategoryID.
        ls_item_je-AccountAssignment-subproject        = <f_item>-SubProjectCode.
        ls_item_je-AccountAssignment-budgetcategory    = <f_item>-BudgetCategoryID.

        APPEND ls_item_je TO lt_item_je.
        CLEAR ls_item_je.

        lv_cnt += 1.
      ENDLOOP.

      lo_post_je->post_je( EXPORTING is_header = ls_header_je
                                     it_item   = lt_item_je
                           IMPORTING it_data   = ls_data_je ).

      IF ls_data_je IS NOT INITIAL.

        MOVE-CORRESPONDING ls_data_je TO ls_temp_data-data EXPANDING NESTED TABLES.
        ls_temp_data-uuid_h   = <f_header>-uuidh.
        ls_temp_data-uuid_upl = <f_header>-UuidUpl.
        ls_temp_data-enduser  = <f_header>-EndUser.
        ls_temp_data-cnt      = <f_header>-Cnt.
        zcl_get_jenumber=>get_instance( )->set_return_data( it_data = ls_temp_data ).

        LOOP AT ls_temp_data-data-log-item TRANSPORTING NO FIELDS
             WHERE typeid = `E`.
          MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
                 ENTITY JournalEntryHeader
                 UPDATE FIELDS ( Status )
                 WITH VALUE #( ( %tky   = <f_header>-%tky
                                 Status = 'F' ) ).
          EXIT.
        ENDLOOP.
      ENDIF.

      CLEAR: lv_cnt,
             ls_header_je,
             lt_item_je,
             ls_data_je,
             ls_temp_data.
    ENDLOOP.

*    DATA lt_je_deep  TYPE TABLE FOR ACTION IMPORT i_journalentrytp~post.
*    DATA ls_je_deep  TYPE STRUCTURE FOR ACTION IMPORT i_journalentrytp~Post.
*    DATA lv_cid      TYPE abp_behv_cid.
*    DATA lt_temp_key TYPE zcl_get_jenumber=>tt_temp_key.
*    DATA ls_temp_key LIKE LINE OF lt_temp_key.
*
*    " Read changed data for action result
*    READ ENTITIES OF zr_upl_je IN LOCAL MODE
*         ENTITY JournalEntryHeader
*         ALL FIELDS WITH
*         CORRESPONDING #( keys )
*         RESULT DATA(lt_header).
*
*    READ ENTITIES OF zr_upl_je IN LOCAL MODE
*         ENTITY JournalEntryHeader BY \_JournalEntryItem
*         ALL FIELDS WITH
*         CORRESPONDING #( lt_header ) "Change keys --> lt_header
*         RESULT DATA(lt_items).
*
*    IF lt_header IS INITIAL.
*      RETURN.
*    ELSE.
*      CLEAR: lt_je_deep,
*             lt_temp_key.
*    ENDIF.
*
*    IF    lt_header[ 1 ]-Status   <> 'S'
*       OR lt_header[ 1 ]-Manual    = 'X'
*       OR lt_header[ 1 ]-Filename IS INITIAL.
*      RETURN.
*    ENDIF.
*
*    TRY.
*        lv_cid = to_upper( cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ) ).
*      CATCH cx_uuid_error.
*        ASSERT 1 = 0.
*    ENDTRY.
*
*    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<f_header>)
*         WHERE Status = 'S'.
*
*      ls_je_deep-%cid = lv_cid && sy-tabix.
*      ls_je_deep-%param-CompanyCode                  = <f_header>-Bukrs.
*      ls_je_deep-%param-DocumentReferenceID          = 'BKPFF'.
*      ls_je_deep-%param-CreatedByUser                = sy-uname.
*      ls_je_deep-%param-BusinessTransactionType      = 'RFBU'. " RFBU'.
*      ls_je_deep-%param-AccountingDocumentType       = <f_header>-Blart.
**      ls_je_deep-%param-DocumentDate = cl_abap_context_info=>get_system_date( ).
**      ls_je_deep-%param-PostingDate = cl_abap_context_info=>get_system_date( ).
*      ls_je_deep-%param-DocumentDate                 = <f_header>-Bldat.
*      ls_je_deep-%param-PostingDate                  = <f_header>-Budat.
*      ls_je_deep-%param-AccountingDocumentHeaderText = <f_header>-Bktxt.
*
*      LOOP AT lt_items ASSIGNING FIELD-SYMBOL(<f_item>)
*           WHERE uuidh = <f_header>-uuidh.
*
*        APPEND INITIAL LINE TO ls_je_deep-%param-_glitems ASSIGNING FIELD-SYMBOL(<f_je_item>).
*        <f_je_item>-GLAccountLineItem = |00{ sy-tabix }|.
*        <f_je_item>-GLAccount         = <f_item>-Hkont.
*        <f_je_item>-HouseBank         = <f_item>-Hbkid.
*        <f_je_item>-HouseBankAccount  = <f_item>-Hktid.
*        <f_je_item>-DocumentItemText  = <f_item>-Sgtxt.
*        <f_je_item>-TaxCode           = <f_item>-Mwskz.
*        <f_je_item>-TaxJurisdiction   = <f_item>-Txjcd.
*
*        APPEND INITIAL LINE TO <f_je_item>-_currencyamount ASSIGNING FIELD-SYMBOL(<f_currencyAmt>).
*        <f_currencyAmt>-CurrencyRole = '00'.
*        <f_currencyamt>-JournalEntryItemAmount += <f_item>-Wrsol * -1.
*        <f_currencyamt>-JournalEntryItemAmount += <f_item>-Wrhab * 1.
*        <f_currencyamt>-Currency                = <f_header>-Waers.
*        <f_item>-Waers = <f_header>-Waers.
*
*      ENDLOOP.
*
*      APPEND ls_je_deep TO lt_je_deep.
*      CLEAR ls_je_deep.
*    ENDLOOP.
*
*    IF lt_je_deep IS NOT INITIAL.
*      MODIFY ENTITIES OF i_journalentrytp
*             ENTITY journalentry
*             EXECUTE post FROM lt_je_deep
*             FAILED DATA(ls_failed_deep)
*             REPORTED DATA(ls_reported_deep)
*             MAPPED DATA(ls_mapped_deep).
*
*      IF ls_failed_deep IS NOT INITIAL.
*
*        LOOP AT ls_reported_deep-JournalEntry ASSIGNING FIELD-SYMBOL(<fs_reported_deep>).
*
*          APPEND VALUE #( uuidh     = lt_header[ 1 ]-uuidh
*                          %is_draft = lt_header[ 1 ]-%is_draft
*                          %msg      = <fs_reported_deep>-%msg ) TO reported-JournalEntryHeader.
*        ENDLOOP.
*      ENDIF.
*      LOOP AT ls_mapped_deep-JournalEntry INTO DATA(ls_je_mapped).
*        ls_temp_key-cid      = ls_je_mapped-%cid.
*        ls_temp_key-pid      = ls_je_mapped-%pid.
*        ls_temp_key-uuid_h   = lt_header[ 1 ]-uuidh.
*        ls_temp_key-uuid_upl = lt_header[ 1 ]-UuidUpl.
*        ls_temp_key-enduser  = lt_header[ 1 ]-EndUser.
*        ls_temp_key-cnt      = lt_header[ 1 ]-Cnt.
*        APPEND ls_temp_key TO lt_temp_key.
*        CLEAR ls_temp_key.
*      ENDLOOP.
*    ENDIF.
*
*    IF lt_temp_key IS NOT INITIAL.
*      zcl_get_jenumber=>get_instance( )->set_temp_key( it_temp_key = lt_temp_key ).
*    ENDIF.
  ENDMETHOD.

  METHOD validateData.
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         FIELDS ( Budat Bldat ) WITH CORRESPONDING #( keys )
         RESULT DATA(lt_header).

    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<f_header>).

      IF <f_header>-Bldat IS INITIAL.

        APPEND VALUE #( %tky = <f_header>-%tky ) TO failed-journalentryheader.

        APPEND VALUE #( %tky           = <f_header>-%tky
                        %msg           = new_message( id       = 'ZJE_MSG'
                                                      number   = 006
                                                      severity = if_abap_behv_message=>severity-error )
                        %element-Bldat = if_abap_behv=>mk-on ) TO reported-journalentryheader.

      ELSEIF <f_header>-Budat IS INITIAL.

        APPEND VALUE #( %tky = <f_header>-%tky ) TO failed-journalentryheader.

        APPEND VALUE #( %tky           = <f_header>-%tky
                        %msg           = new_message( id       = 'ZJE_MSG'
                                                      number   = 005
                                                      severity = if_abap_behv_message=>severity-error )
                        %element-Budat = if_abap_behv=>mk-on ) TO reported-journalentryheader.

      ENDIF.

    ENDLOOP.
  ENDMETHOD.

  METHOD reCalcTotalDebit.
    TYPES: BEGIN OF ty_amount_per_currencycode,
             amount        TYPE ztb_je_h-total_debit,
             currency_code TYPE ztb_je_h-waers,
           END OF ty_amount_per_currencycode.

    DATA amounts_per_currencycode TYPE STANDARD TABLE OF ty_amount_per_currencycode.

    " Read all relevant JE Header instances.
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         FIELDS ( TotalDebit Waers )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_header).

    " Read all associated JE Items and add them to the total debit.
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader BY \_JournalEntryItem
         FIELDS ( Wrsol Waers )
         WITH CORRESPONDING #( lt_header )
         LINK DATA(items_links)
         RESULT DATA(lt_items).

    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<header>).

      IF <header>-Waers IS INITIAL.
        <header>-Waers = 'USD'.
      ENDIF.

      " Set the start for the calculation.
*      amounts_per_currencycode = VALUE #( ( amount        = <header>-TotalDebit
*                                            currency_code = <header>-Waers ) ).

      LOOP AT items_links INTO DATA(item_link) USING KEY id WHERE source-%tky = <header>-%tky.

        DATA(debit) = lt_items[ KEY id
                                %tky = item_link-target-%tky ].

        IF debit-Waers IS INITIAL.
          debit-Waers = 'USD'.
        ENDIF.

        COLLECT VALUE ty_amount_per_currencycode( amount        = debit-Wrsol
                                                  currency_code = debit-Waers ) INTO amounts_per_currencycode.

      ENDLOOP.

      CLEAR <header>-TotalDebit.
      LOOP AT amounts_per_currencycode INTO DATA(amount_per_currencycode).
        " If needed do a Currency Conversion
        IF amount_per_currencycode-currency_code = <header>-Waers.
          <header>-TotalDebit += amount_per_currencycode-amount.
        ELSE.
*          /dmo/cl_flight_amdp=>convert_currency(
*             EXPORTING
*               iv_amount                   =  amount_per_currencycode-amount
*               iv_currency_code_source     =  amount_per_currencycode-currency_code
*               iv_currency_code_target     =  <header>-Waers
*               iv_exchange_rate_date       =  cl_abap_context_info=>get_system_date( )
*             IMPORTING
*               ev_amount                   = DATA(total_booking_price_per_curr)
*            ).
*          <header>-TotalDebit += total_booking_price_per_curr.
        ENDIF.
      ENDLOOP.
      CLEAR amounts_per_currencycode.
    ENDLOOP.

    " write back the modified total_debit
    MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
           ENTITY JournalEntryHeader
           UPDATE FIELDS ( TotalDebit Waers )
           WITH CORRESPONDING #( lt_header ).
  ENDMETHOD.

  METHOD reCalcTotalCredit.
    TYPES: BEGIN OF ty_amount_per_currencycode,
             amount        TYPE ztb_je_h-total_credit,
             currency_code TYPE ztb_je_h-waers,
           END OF ty_amount_per_currencycode.

    DATA amounts_per_currencycode TYPE STANDARD TABLE OF ty_amount_per_currencycode.

    " Read all relevant JE Header instances.
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         FIELDS ( TotalCredit Waers )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_header).

    " Read all associated JE Items and add them to the total credit.
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader BY \_JournalEntryItem
         FIELDS ( Wrhab Waers )
         WITH CORRESPONDING #( lt_header )
         LINK DATA(items_links)
         RESULT DATA(lt_items).

    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<header>).

      IF <header>-Waers IS INITIAL.
        <header>-Waers = 'USD'.
      ENDIF.

      LOOP AT items_links INTO DATA(item_link) USING KEY id WHERE source-%tky = <header>-%tky.

        DATA(credit) = lt_items[ KEY id
                                 %tky = item_link-target-%tky ].

        IF credit-Waers IS INITIAL.
          credit-Waers = 'USD'.
        ENDIF.

        COLLECT VALUE ty_amount_per_currencycode( amount        = credit-Wrhab
                                                  currency_code = credit-Waers ) INTO amounts_per_currencycode.

      ENDLOOP.

      CLEAR <header>-TotalCredit.
      LOOP AT amounts_per_currencycode INTO DATA(amount_per_currencycode).
        " If needed do a Currency Conversion
        IF amount_per_currencycode-currency_code = <header>-Waers.
          <header>-TotalCredit += amount_per_currencycode-amount.
        ELSE.
*          /dmo/cl_flight_amdp=>convert_currency(
*             EXPORTING
*               iv_amount                   =  amount_per_currencycode-amount
*               iv_currency_code_source     =  amount_per_currencycode-currency_code
*               iv_currency_code_target     =  <header>-Waers
*               iv_exchange_rate_date       =  cl_abap_context_info=>get_system_date( )
*             IMPORTING
*               ev_amount                   = DATA(total_booking_price_per_curr)
*            ).
*          <header>-TotalDebit += total_booking_price_per_curr.
        ENDIF.
      ENDLOOP.
      CLEAR amounts_per_currencycode.
    ENDLOOP.

    " write back the modified total_debit
    MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
           ENTITY JournalEntryHeader
           UPDATE FIELDS ( TotalCredit Waers )
           WITH CORRESPONDING #( lt_header ).
  ENDMETHOD.

  METHOD setDefaultValues.
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         FIELDS ( Bktxt
                  Bukrs
                  Waers
                  Id
                  CreatedBy
                  CreatedAt
                  LocalLastChangedBy
                  LocalLastChangedAt
                  LastChangedAt )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_header).

    " If Status is already set, do nothing
    DELETE lt_header WHERE Bukrs IS NOT INITIAL.
    IF lt_header IS INITIAL.
      RETURN.
    ELSE.
      DATA(ls_header) = lt_header[ 1 ].
    ENDIF.

    SELECT SINGLE FROM ztb_je_h AS a
      FIELDS MAX( a~id ) + 1
      WHERE a~uuid_upl = @ls_header-UuidUpl
        AND a~end_user = @ls_header-EndUser
        AND a~cnt      = @ls_header-Cnt
      INTO @DATA(max_id).

    SELECT SINGLE FROM ztb_je_hd AS a
      FIELDS MAX( a~id ) + 1
      WHERE a~uuidupl = @ls_header-UuidUpl
        AND a~enduser = @ls_header-EndUser
        AND a~cnt     = @ls_header-Cnt
      INTO @DATA(max_id_d).

    GET TIME STAMP FIELD DATA(ts).

    MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
           ENTITY JournalEntryHeader
           UPDATE FIELDS ( Bktxt Bukrs Waers Id CreatedBy CreatedAt LocalLastChangedBy )
           WITH VALUE #( FOR header IN lt_header
                         ( %tky               = header-%tky
                           Bktxt              = |Input JE manually|
                           Bukrs              = |1710|
                           Waers              = |USD|
                           Id                 = COND #( WHEN max_id >= max_id_d
                                                        THEN max_id
                                                        ELSE max_id_d )
                           CreatedBy          = cl_abap_context_info=>get_user_technical_name( )
                           CreatedAt          = ts
                           LocalLastChangedBy = cl_abap_context_info=>get_user_technical_name( ) ) ).
  ENDMETHOD.

  METHOD Submit.
    DATA lv_error TYPE abap_boolean VALUE abap_false.

    " Check bldat and budat
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         FIELDS ( Bldat Budat )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_check).

    LOOP AT lt_check ASSIGNING FIELD-SYMBOL(<f_check>).

      IF <f_check>-Bldat IS INITIAL.
        APPEND VALUE #( %tky = <f_check>-%tky ) TO failed-journalentryheader.

        APPEND VALUE #( %tky           = <f_check>-%tky
                        %msg           = new_message( id       = 'ZJE_MSG'
                                                      number   = 006
                                                      severity = if_abap_behv_message=>severity-error )
                        %element-Bldat = if_abap_behv=>mk-on ) TO reported-journalentryheader.

        lv_error = abap_true.

      ELSEIF <f_check>-Budat IS INITIAL.
        APPEND VALUE #( %tky = <f_check>-%tky ) TO failed-journalentryheader.

        APPEND VALUE #( %tky           = <f_check>-%tky
                        %msg           = new_message( id       = 'ZJE_MSG'
                                                      number   = 005
                                                      severity = if_abap_behv_message=>severity-error )
                        %element-Budat = if_abap_behv=>mk-on ) TO reported-journalentryheader.
        lv_error = abap_true.

      ENDIF.

    ENDLOOP.

    IF lv_error = abap_true.
      RETURN.
    ENDIF.

    " Modify Header instance
    MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
           ENTITY JournalEntryHeader
           UPDATE FIELDS ( Status Reason )
           WITH VALUE #( FOR key IN keys
                         ( %tky   = key-%tky
                           Status = 'U'
                           Reason = ''  ) ).

    " Read changed data for action result
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         ALL FIELDS WITH
         CORRESPONDING #( keys )
         RESULT FINAL(lt_header).

    result = VALUE #( FOR ls_header IN lt_header
                      ( %tky   = ls_header-%tky
                        %param = ls_header ) ).

    DATA lt_create_je_l TYPE TABLE FOR CREATE zr_upl_je\\JournalEntryHeader\_JournalEntryLog.
    DATA lv_log_tabix   TYPE sy-tabix.
    GET TIME STAMP FIELD DATA(ts).

    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<f_h_data>).

      lv_log_tabix = sy-tabix.
      TRY.
          DATA(lv_log_uuid) = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ).
        CATCH cx_uuid_error.
          ASSERT 1 = 2.
      ENDTRY.
      APPEND VALUE #( %is_draft = <f_h_data>-%is_draft
                      uuidh     = <f_h_data>-uuidh
                      %target   = VALUE #( ( %cid               = lv_log_uuid && lv_log_tabix
                                             %is_draft          = <f_h_data>-%is_draft
                                             uuidlog            = lv_log_uuid
                                             belnr              = ''
                                             Status             = 'U'
                                             MessageId          = '1'
                                             MessageDes         = |Journal entry submitted successfully.|
                                             UuidH              = <f_h_data>-uuidh
                                             UuidUpl            = <f_h_data>-UuidUpl
                                             EndUser            = <f_h_data>-EndUser
                                             Cnt                = <f_h_data>-Cnt
                                             createdby          = cl_abap_context_info=>get_user_technical_name( )
                                             createdat          = ts
                                             locallastchangedby = cl_abap_context_info=>get_user_technical_name( )
                                             locallastchangedat = ts
                                             lastchangedat      = ts ) ) )
             TO lt_create_je_l.
    ENDLOOP.

    IF lt_create_je_l IS NOT INITIAL.
      MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
             ENTITY JournalEntryHeader
             CREATE BY \_JournalEntryLog
             FIELDS ( UuidLog
                      Belnr
                      Status
                      MessageId
                      MessageDes
                      UuidH
                      UuidUpl
                      EndUser
                      Cnt
                      CreatedBy
                      CreatedAt
                      LocalLastChangedAt
                      LocalLastChangedBy
                      LastChangedAt )
             WITH lt_create_je_l.
    ENDIF.
  ENDMETHOD.

  METHOD setItems.
    DATA lt_items_create TYPE TABLE FOR CREATE zr_upl_je\\JournalEntryHeader\_JournalEntryItem.
    DATA ls_item         LIKE LINE OF lt_items_create.
    DATA lt_target       LIKE ls_item-%target.
    DATA ls_target       LIKE LINE OF lt_target.

    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         ALL FIELDS
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_header).

    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader BY \_File
         ALL FIELDS
         WITH CORRESPONDING #( lt_header )
         RESULT DATA(lt_file).

    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader BY \_JournalEntryItem
         ALL FIELDS
         WITH CORRESPONDING #( lt_header )
         RESULT DATA(lt_items).

    IF    lt_items              IS NOT INITIAL
       OR lt_header             IS INITIAL
       OR lt_file[ 1 ]-Filename IS NOT INITIAL.
      RETURN.
    ENDIF.

    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<f_header>).

      ls_target-%is_draft = <f_header>-%is_draft.
      ls_target-Waers     = |USD|.
      ls_target-uuidh     = <f_header>-uuidh.
      ls_target-UuidUpl   = <f_header>-UuidUpl.
      ls_target-EndUser   = <f_header>-EndUser.
      ls_target-Cnt       = <f_header>-Cnt.

      APPEND ls_target TO lt_target.
      CLEAR ls_target.

      ls_item-%is_draft = <f_header>-%is_draft.
      ls_item-%target   = CORRESPONDING #( lt_target ).
      ls_item-uuidh     = <f_header>-uuidh.
      APPEND ls_item TO lt_items_create.

    ENDLOOP.

    MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
           ENTITY JournalEntryHeader
           CREATE BY \_JournalEntryItem
           AUTO FILL CID WITH lt_items_create.
  ENDMETHOD.

  METHOD postJEManual.
    DATA ls_header_je TYPE zst_post_je_h.
    DATA lt_item_je   TYPE ztt_post_je_item.
    DATA ls_item_je   TYPE zst_post_je_item.
    DATA lv_cnt       TYPE i VALUE IS INITIAL.
    DATA ls_data_je   TYPE zst_je_res_data.
    DATA ls_temp_data TYPE zcl_get_jenumber=>ty_temp_data.

    " Read changed data for action result
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         ALL FIELDS WITH
         CORRESPONDING #( keys )
         RESULT DATA(lt_header).

    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader BY \_JournalEntryItem
         ALL FIELDS WITH
         CORRESPONDING #( lt_header )
         RESULT DATA(lt_items).

    IF lt_header IS INITIAL.
      RETURN.
    ELSE.
      CLEAR ls_data_je.
    ENDIF.

    " -------------------------------------------------------------------------------------------------------------------------------------------
    DATA(lo_post_je) = NEW zcl_enh_post_je( ).
    DATA lr_hkont TYPE RANGE OF hkont.
    DATA lr_grant TYPE RANGE OF I_GrantStdVH-GrantID.

    lr_hkont = VALUE #( ( sign = 'I' option = 'BT' low = '0010000000' high = '0039999999' ) ).
    lr_grant = VALUE #( ( sign = 'I' option = 'BT' low = '00000000000000000996' high = '00000000000000000999' ) ).

    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<f_header>)
         WHERE     Status    = 'S'
               AND Manual    = 'X'
               AND JENumber IS INITIAL
               AND Filename IS INITIAL.

      ls_header_je-OriginalReferenceDocumentType = |BKPFF|.
      ls_header_je-BusinessTransactionType       = |RFBU|.
      ls_header_je-CompanyCode                   = <f_header>-Bukrs.
      ls_header_je-AccountingDocumentType        = <f_header>-Blart.
      ls_header_je-DocumentReferenceID           = ||.
      ls_header_je-DocumentHeaderText            = <f_header>-Bktxt.
      ls_header_je-CreatedByUser                 = cl_abap_context_info=>get_user_technical_name( ).
      ls_header_je-DocumentDate                  = |{ <f_header>-Bldat+0(4) }-{ <f_header>-Bldat+4(2) }-{ <f_header>-Bldat+6(2) }|.
      ls_header_je-PostingDate                   = |{ <f_header>-Budat+0(4) }-{ <f_header>-Budat+4(2) }-{ <f_header>-Budat+6(2) }|.

      LOOP AT lt_items ASSIGNING FIELD-SYMBOL(<f_item>)
           WHERE uuidh = <f_header>-uuidh.

        ls_item_je-ReferenceDocumentItem = lv_cnt + 1.
        CONDENSE ls_item_je-ReferenceDocumentItem NO-GAPS.

        ls_item_je-GLAccount                   = <f_item>-Hkont.
        ls_item_je-CompanyCode                 = |1710|.
        ls_item_je-AmountInTransactionCurrency = COND #( WHEN <f_item>-Wrsol <> 0
                                                         THEN |{ <f_item>-Wrsol * -1 SIGN = LEFT }|
                                                         ELSE |{ <f_item>-Wrhab * 1  SIGN = LEFT }| ).

        ls_item_je-DebitCreditCode             = COND #( WHEN <f_item>-Wrsol <> 0
                                                         THEN |H|
                                                         ELSE |S| ).

        ls_item_je-DocumentItemText            = <f_item>-Sgtxt.
        ls_item_je-AccountAssignment-costcenter            = |0017100001|.
        ls_item_je-AccountAssignment-profitcenter          = |RCUH|.
        ls_item_je-AccountAssignment-segment               = |1000_A|.
        ls_item_je-AccountAssignment-wbselement            = |RCUH|.
        ls_item_je-AccountAssignment-functionalarea        = |RCUHFA|.
        ls_item_je-AccountAssignment-accountassignmenttype = |PR|.
        ls_item_je-AccountAssignment-fund                  = |RCUHEX|.
*        ls_item_je-AccountAssignment-grantid               = <f_item>-GrantID.

        IF     <f_item>-GrantID IN lr_grant
           AND <f_item>-Hkont   IN lr_hkont.
          ls_item_je-AccountAssignment-grantid = ''.
        ELSE.
          ls_item_je-AccountAssignment-grantid = <f_item>-GrantID.
        ENDIF.
        ls_item_je-AccountAssignment-subbudgetcategory = <f_item>-SubBudgetCategoryID.
        ls_item_je-AccountAssignment-subproject        = <f_item>-SubProjectCode.
        ls_item_je-AccountAssignment-budgetcategory    = <f_item>-BudgetCategoryID.

        APPEND ls_item_je TO lt_item_je.
        CLEAR ls_item_je.

        lv_cnt += 1.
      ENDLOOP.

      lo_post_je->post_je( EXPORTING is_header = ls_header_je
                                     it_item   = lt_item_je
                           IMPORTING it_data   = ls_data_je ).

      IF ls_data_je IS NOT INITIAL.

        MOVE-CORRESPONDING ls_data_je TO ls_temp_data-data EXPANDING NESTED TABLES.
        ls_temp_data-uuid_h   = <f_header>-uuidh.
        ls_temp_data-uuid_upl = <f_header>-UuidUpl.
        ls_temp_data-enduser  = <f_header>-EndUser.
        ls_temp_data-cnt      = <f_header>-Cnt.
        zcl_get_jenumber=>get_instance( )->set_return_data( it_data = ls_temp_data ).

        LOOP AT ls_temp_data-data-log-item TRANSPORTING NO FIELDS
             WHERE typeid = `E`.
          MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
                 ENTITY JournalEntryHeader
                 UPDATE FIELDS ( Status )
                 WITH VALUE #( ( %tky   = <f_header>-%tky
                                 Status = 'F' ) ).
          EXIT.
        ENDLOOP.
      ENDIF.

      CLEAR: lv_cnt,
             ls_header_je,
             lt_item_je,
             ls_data_je,
             ls_temp_data.
    ENDLOOP.
*    DATA lt_je_deep  TYPE TABLE FOR ACTION IMPORT i_journalentrytp~post.
*    DATA ls_je_deep  TYPE STRUCTURE FOR ACTION IMPORT i_journalentrytp~Post.
*    DATA lv_cid      TYPE abp_behv_cid.
*    DATA lt_temp_key TYPE zcl_get_jenumber=>tt_temp_key.
*    DATA ls_temp_key LIKE LINE OF lt_temp_key.
*
*    " Read changed data for action result
*    READ ENTITIES OF zr_upl_je IN LOCAL MODE
*         ENTITY JournalEntryHeader
*         ALL FIELDS WITH
*         CORRESPONDING #( keys )
*         RESULT DATA(lt_header).
*
*    IF lt_header IS INITIAL.
*      RETURN.
*    ENDIF.
*
*    IF    lt_header[ 1 ]-Manual   <> 'X'
*       OR lt_header[ 1 ]-Status   <> 'S'
*       OR lt_header[ 1 ]-Filename IS NOT INITIAL.
*      RETURN.
*    ENDIF.
*
*    READ ENTITIES OF zr_upl_je IN LOCAL MODE
*         ENTITY JournalEntryHeader BY \_JournalEntryItem
*         ALL FIELDS WITH
*         CORRESPONDING #( keys )
*         RESULT DATA(lt_items).
*
*    TRY.
*        lv_cid = to_upper( cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ) ).
*      CATCH cx_uuid_error.
*        ASSERT 1 = 0.
*    ENDTRY.
*
*    LOOP AT lt_header ASSIGNING FIELD-SYMBOL(<f_header>)
*         WHERE Status = 'S'.
*
*      ls_je_deep-%cid = lv_cid && sy-tabix.
*      ls_je_deep-%param-CompanyCode                  = |1710|.
*      ls_je_deep-%param-DocumentReferenceID          = 'BKPFF'.
*      ls_je_deep-%param-CreatedByUser                = sy-uname.
*      ls_je_deep-%param-BusinessTransactionType      = 'RFBU'. " RFBU'.
*      ls_je_deep-%param-AccountingDocumentType       = |SA|.
*      ls_je_deep-%param-DocumentDate                 = <f_header>-Bldat.
*      ls_je_deep-%param-PostingDate                  = <f_header>-Budat.
*      ls_je_deep-%param-AccountingDocumentHeaderText = |Post JE Document Manually.|.
*
*      LOOP AT lt_items ASSIGNING FIELD-SYMBOL(<f_item>)
*           WHERE uuidh = <f_header>-uuidh.
*
*        APPEND INITIAL LINE TO ls_je_deep-%param-_glitems ASSIGNING FIELD-SYMBOL(<f_je_item>).
*        <f_je_item>-GLAccountLineItem = |00{ sy-tabix }|.
*        <f_je_item>-GLAccount         = |{ <f_item>-Hkont ALPHA = IN } |. "|0011001090|
*        <f_je_item>-HouseBank         = |FHB1|.
*        <f_je_item>-HouseBankAccount  = |FHB1|.
*        <f_je_item>-DocumentItemText  = <f_item>-Sgtxt.
*        <f_je_item>-TaxCode           = <f_item>-Mwskz.
*        <f_je_item>-TaxJurisdiction   = <f_item>-Txjcd.
*        <f_je_item>-CompanyCode       = |1710|.
*
*        APPEND INITIAL LINE TO <f_je_item>-_currencyamount ASSIGNING FIELD-SYMBOL(<f_currencyAmt>).
*        <f_currencyAmt>-CurrencyRole = '00'.
*        <f_currencyamt>-JournalEntryItemAmount += <f_item>-Wrsol * -1.
*        <f_currencyamt>-JournalEntryItemAmount += <f_item>-Wrhab * 1.
*        <f_currencyamt>-Currency                = |USD|.
*        <f_item>-Waers = |USD|.
*
*      ENDLOOP.
*
*      APPEND ls_je_deep TO lt_je_deep.
*      CLEAR ls_je_deep.
*    ENDLOOP.
*
*    IF lt_je_deep IS NOT INITIAL.
*      MODIFY ENTITIES OF i_journalentrytp
*             ENTITY journalentry
*             EXECUTE post FROM lt_je_deep
*             FAILED DATA(ls_failed_deep)
*             REPORTED DATA(ls_reported_deep)
*             MAPPED DATA(ls_mapped_deep).
*
*      IF ls_failed_deep IS NOT INITIAL.
*
*        LOOP AT ls_reported_deep-JournalEntry ASSIGNING FIELD-SYMBOL(<fs_reported_deep>).
*
*          APPEND VALUE #( uuidh     = lt_header[ 1 ]-uuidh
*                          %is_draft = lt_header[ 1 ]-%is_draft
*                          %msg      = <fs_reported_deep>-%msg ) TO reported-JournalEntryHeader.
*        ENDLOOP.
*      ENDIF.
*      LOOP AT ls_mapped_deep-JournalEntry INTO DATA(ls_je_mapped).
*        ls_temp_key-cid      = ls_je_mapped-%cid.
*        ls_temp_key-pid      = ls_je_mapped-%pid.
*        ls_temp_key-uuid_h   = lt_header[ 1 ]-uuidh.
*        ls_temp_key-uuid_upl = lt_header[ 1 ]-UuidUpl.
*        ls_temp_key-enduser  = lt_header[ 1 ]-EndUser.
*        ls_temp_key-cnt      = lt_header[ 1 ]-Cnt.
*        APPEND ls_temp_key TO lt_temp_key.
*        CLEAR ls_temp_key.
*      ENDLOOP.
*    ENDIF.
*
*    IF lt_temp_key IS NOT INITIAL.
*      zcl_get_jenumber=>get_instance( )->set_temp_key( it_temp_key = lt_temp_key ).
*    ENDIF.
  ENDMETHOD.

  METHOD batchStatus.
    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         ALL FIELDS WITH
         CORRESPONDING #( keys )
         RESULT DATA(lt_header).

    DELETE lt_header WHERE Status <> 'S' AND Status <> 'R'.
    IF lt_header IS INITIAL.
      RETURN.
    ENDIF.

    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader BY \_File
         ALL FIELDS
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_file).

    MODIFY ENTITIES OF zr_upl_je IN LOCAL MODE
           ENTITY File
           EXECUTE updBatchStatus
           FROM CORRESPONDING #( lt_file ).
  ENDMETHOD.

  METHOD get_instance_authorizations.
    DATA lv_check_s TYPE abap_boolean.
    DATA lv_check_a TYPE abap_boolean.

    READ ENTITIES OF zr_upl_je IN LOCAL MODE
         ENTITY JournalEntryHeader
         FIELDS ( uuidh Status )
         WITH CORRESPONDING #( keys )
         RESULT DATA(lt_header)
         FAILED failed.

    IF lt_header IS INITIAL.
      RETURN.
    ENDIF.

    LOOP AT lt_header INTO DATA(ls_header).

      IF requested_authorizations-%action-Submit = if_abap_behv=>mk-on.
        NEW zcl_author_je( )->check_submit( EXPORTING action  = c_submit
                                            CHANGING  c_allow = lv_check_s  ).

        IF lv_check_s = abap_false.

          APPEND VALUE #( %tky = ls_header-%tky ) TO failed-journalentryheader.
          APPEND VALUE #( %tky = ls_header-%tky
                          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                        text     = 'No Authorization to submit the JE.' ) )
                 TO reported-journalentryheader.

        ELSEIF is_submit( uuid_h   = ls_header-uuidh
                          is_draft = ls_header-%is_draft ) = abap_false.

          APPEND VALUE #( %tky = ls_header-%tky ) TO failed-journalentryheader.
          APPEND VALUE #( %tky = ls_header-%tky
                          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                        text     = 'Cannot submit JEs created by other users' ) )
                 TO reported-journalentryheader.

        ENDIF.

        APPEND VALUE #( %tky           = ls_header-%tky
                        %action-Submit = COND #( WHEN lv_check_s = abap_false
                                                 THEN if_abap_behv=>auth-unauthorized
                                                 ELSE if_abap_behv=>auth-allowed ) ) TO result.

      ELSEIF requested_authorizations-%action-postData = if_abap_behv=>mk-on.
        NEW zcl_author_je( )->check_approve( EXPORTING action  = c_approve
                                             CHANGING  c_allow = lv_check_a ).

        IF lv_check_a = abap_false.
          APPEND VALUE #( %tky = ls_header-%tky ) TO failed-journalentryheader.
          APPEND VALUE #( %tky = ls_header-%tky
                          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                        text     = 'No Authorization to approve the JE.' ) )
                 TO reported-journalentryheader.
        ELSEIF is_approve( uuid_h   = ls_header-uuidh
                           is_draft = ls_header-%is_draft ) = abap_false.
          APPEND VALUE #( %tky = ls_header-%tky ) TO failed-journalentryheader.
          APPEND VALUE #(
              %tky = ls_header-%tky
              %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                            text     = 'The approver must be different from the submitter.' ) )
                 TO reported-journalentryheader.
          lv_check_a = abap_false.
        ENDIF.

        APPEND VALUE #( %tky             = ls_header-%tky
                        %action-postdata = COND #( WHEN lv_check_a = abap_false
                                                   THEN if_abap_behv=>auth-unauthorized
                                                   ELSE if_abap_behv=>auth-allowed ) ) TO result.
      ENDIF.

      CLEAR: lv_check_s,
             lv_check_a.
    ENDLOOP.
  ENDMETHOD.

  METHOD get_global_authorizations.
    DATA lv_check TYPE abap_boolean.

    IF requested_authorizations-%action-Submit = if_abap_behv=>mk-on.

      NEW zcl_author_je( )->check_submit( EXPORTING action  = c_submit
                                          CHANGING  c_allow = lv_check  ).

      IF lv_check = abap_false.
        result-%action-Submit = if_abap_behv=>auth-unauthorized.
      ELSE.
        result-%action-Submit = if_abap_behv=>auth-allowed.
      ENDIF.
    ENDIF.

    IF requested_authorizations-%action-postData = if_abap_behv=>mk-on.

      NEW zcl_author_je( )->check_approve( EXPORTING action  = c_approve
                                           CHANGING  c_allow = lv_check ).
      IF lv_check = abap_false.
        result-%action-postData = if_abap_behv=>auth-unauthorized.

      ELSE.
        result-%action-postData = if_abap_behv=>auth-allowed.
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD is_approve.
    DATA(user_id) = xco_cp=>sy->user( )->name.

    IF is_draft = '01'.
      SELECT SINGLE COUNT( * ) FROM ztb_je_hd
        WHERE uuidh = @uuid_h
          AND (    status = 'U'
                OR status = 'F' )
          AND locallastchangedby = @user_id.
    ELSE.
      SELECT SINGLE COUNT( * ) FROM ztb_je_h
        WHERE uuid_h = @uuid_h
          AND (    status = 'U'
                OR status = 'F' )
          AND local_last_changed_by = @user_id.
    ENDIF.

    IF sy-subrc = 0.
      is_approve = abap_false.
    ELSE.
      is_approve = abap_true.
    ENDIF.
  ENDMETHOD.

  METHOD is_submit.
    DATA(user_id) = xco_cp=>sy->user( )->name.

    IF is_draft = '01'.
      SELECT SINGLE COUNT( * ) FROM ztb_je_hd
        WHERE uuidh     = @uuid_h
          AND createdby = @user_id.
    ELSE.
      SELECT SINGLE COUNT( * ) FROM ztb_je_h
        WHERE uuid_h     = @uuid_h
          AND created_by = @user_id.
    ENDIF.

    IF sy-subrc <> 0.
      is_submit = abap_false.
    ELSE.
      is_submit = abap_true.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
