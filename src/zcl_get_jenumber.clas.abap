CLASS zcl_get_jenumber DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-DATA go_instance TYPE REF TO zcl_get_jenumber.

    CLASS-METHODS get_instance RETURNING VALUE(result) TYPE REF TO zcl_get_jenumber.

    TYPES: BEGIN OF ty_temp_key,
             cid      TYPE abp_behv_cid,
             pid      TYPE abp_behv_pid,
             uuid_h   TYPE uuid,
             uuid_upl TYPE uuid,
             EndUser  TYPE syuname,
             Cnt      TYPE int4,
           END OF ty_temp_key,
           tt_temp_key TYPE STANDARD TABLE OF ty_temp_key WITH DEFAULT KEY.
    TYPES: BEGIN OF ty_final_key,
             uuid_h   TYPE uuid,
             uuid_upl TYPE uuid,
             EndUser  TYPE syuname,
             Cnt      TYPE int4,
             cid      TYPE abp_behv_cid,
             bukrs    TYPE bukrs,
             belnr    TYPE belnr_d,
             gjahr    TYPE gjahr,
           END OF ty_final_key.
    TYPES: BEGIN OF ty_temp_data,
             uuid_h   TYPE uuid,
             uuid_upl TYPE uuid,
             EndUser  TYPE syuname,
             Cnt      TYPE int4,
             data     TYPE zst_je_res_data,
           END OF ty_temp_data.
    TYPES tt_final_key TYPE STANDARD TABLE OF ty_final_key WITH DEFAULT KEY.
    TYPES tt_header    TYPE STANDARD TABLE OF ztb_je_h WITH DEFAULT KEY.
    TYPES tt_temp_data TYPE STANDARD TABLE OF ty_temp_data WITH DEFAULT KEY.

    DATA temp_key  TYPE tt_temp_key.
    DATA temp_data TYPE ty_temp_data.
    DATA real_data TYPE STANDARD TABLE OF ty_temp_data.

    TYPES lt_header TYPE TABLE FOR READ RESULT zr_upl_je\\journalentryheader.

    METHODS set_temp_key          IMPORTING it_temp_key   TYPE tt_temp_key.
    METHODS set_return_data       IMPORTING it_data       TYPE ty_temp_data.

    METHODS convert_temp_to_final RETURNING VALUE(result) TYPE tt_final_key.
    METHODS convert_temp_to_data  RETURNING VALUE(result) TYPE tt_temp_data.

    METHODS additional_save IMPORTING it_create TYPE tt_header
                                      it_delete TYPE tt_header.

    METHODS write_log_approve IMPORTING it_header TYPE lt_header.
    METHODS write_log_reject  IMPORTING it_header TYPE lt_header.
    METHODS clean_up.

ENDCLASS.



CLASS ZCL_GET_JENUMBER IMPLEMENTATION.


  METHOD additional_save.
    DATA lv_msg TYPE string.
    DATA lt_log TYPE TABLE OF ztb_je_log.

    GET TIME STAMP FIELD DATA(ts).

    FINAL(lt_je_key) = convert_temp_to_final( ).

    LOOP AT it_create INTO DATA(ls_create).
      READ TABLE lt_je_key INTO FINAL(ls_je_key) WITH KEY uuid_h = ls_create-uuid_h.
      IF sy-subrc <> 0.
        CONTINUE.
      ENDIF.

      ls_create-belnr    = ls_je_key-belnr.
      ls_create-gjahr    = ls_je_key-gjahr.
      ls_create-uuid_h   = ls_je_key-uuid_h.
      ls_create-uuid_upl = ls_je_key-uuid_upl.
      ls_create-end_user = ls_je_key-enduser.
      ls_create-cnt      = ls_je_key-cnt.
      ls_create-status   = 'S'.
      UPDATE ztb_je_h SET belnr = @ls_create-belnr,
                          gjahr = @ls_create-gjahr,
                          status = @ls_create-status
          WHERE uuid_h = @ls_je_key-uuid_h.

      TRY.
          APPEND VALUE #( uuid_log              = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( )
                          belnr                 = ls_create-belnr
                          status                = 'S'
                          message_id            = '0'
                          message_des           = |Journal entry posted successfully.| "{ ls_create-belnr } { ls_create-gjahr }|
                          uuid_h                = ls_create-uuid_h
                          uuid_upl              = ls_create-uuid_upl
                          end_user              = ls_create-end_user
                          cnt                   = ls_create-cnt
                          created_by            = sy-uname
                          created_at            = ts
                          local_last_changed_by = sy-uname
                          local_last_changed_at = ts
                          last_changed_at       = ts ) TO lt_log.
        CATCH cx_uuid_error.
          ASSERT 1 = 2.
      ENDTRY.
    ENDLOOP.

    IF lt_log IS NOT INITIAL.
      INSERT ztb_je_log FROM TABLE @lt_log.
      CLEAR lt_log.
    ENDIF.

    " ---------------------------------------------------------------------
    FINAL(lt_je_data) = convert_temp_to_data( ).

    IF lt_je_data IS NOT INITIAL.

      SELECT * FROM ztb_je_h
        FOR ALL ENTRIES IN @lt_je_data
        WHERE uuid_h   = @lt_je_data-uuid_h
        ORDER BY PRIMARY KEY
        INTO TABLE @DATA(lt_je_h).

    ELSE.
      RETURN.
    ENDIF.

    LOOP AT lt_je_data ASSIGNING FIELD-SYMBOL(<f_je_data>).

      ls_create-belnr    = <f_je_data>-data-journalentrycreateconfirmation-AccountingDocument.
      ls_create-gjahr    = <f_je_data>-data-journalentrycreateconfirmation-FiscalYear.
      ls_create-bukrs    = <f_je_data>-data-journalentrycreateconfirmation-CompanyCode.
      ls_create-uuid_h   = <f_je_data>-uuid_h.
      ls_create-uuid_upl = <f_je_data>-uuid_upl.
      ls_create-end_user = <f_je_data>-enduser.
      ls_create-cnt      = <f_je_data>-cnt.

      LOOP AT <f_je_data>-data-log-item ASSIGNING FIELD-SYMBOL(<f_log>).
        ls_create-status = COND #( WHEN <f_log>-typeid = `E` THEN `F` ELSE `S` ).
        CONCATENATE <f_log>-note lv_msg INTO lv_msg SEPARATED BY `.`.
        lv_msg = condense( lv_msg ).
      ENDLOOP.

      IF ls_create-status = `F`.
        CLEAR: ls_create-belnr,
               ls_create-gjahr,
               ls_create-url.
      ELSE.

        IF ls_create-bukrs IS INITIAL.
          ls_create-bukrs = '1710'.
        ENDIF.

        " Providing the host name is not necessary, making it more convenient when transporting to other environments.
        ls_create-url = |/ui#AccountingDocument-displayV2&/| &
                        |C_ManageJournalEntryTP(CompanyCode='{ ls_create-bukrs }',| &
                        |FiscalYear='{ ls_create-gjahr }',AccountingDocument='{ ls_create-belnr }')|.
      ENDIF.

      READ TABLE lt_je_h ASSIGNING FIELD-SYMBOL(<f_je_h>)
           WITH KEY uuid_h = ls_create-uuid_h BINARY SEARCH.

      IF sy-subrc = 0.
        <f_je_h>-belnr  = ls_create-belnr.
        <f_je_h>-gjahr  = ls_create-gjahr.
        <f_je_h>-Status = ls_create-status.
        <f_je_h>-Url    = ls_create-url.
      ENDIF.

      TRY.
          APPEND VALUE #( uuid_log              = xco_cp=>uuid( )->value
                          belnr                 = ls_create-belnr
                          status                = ls_create-status
                          message_id            = '0'
                          message_des           = lv_msg
                          uuid_h                = ls_create-uuid_h
                          uuid_upl              = ls_create-uuid_upl
                          end_user              = ls_create-end_user
                          cnt                   = ls_create-cnt
                          created_by            = cl_abap_context_info=>get_user_technical_name( )
                          created_at            = ts
                          local_last_changed_by = cl_abap_context_info=>get_user_technical_name( )
                          local_last_changed_at = ts
                          last_changed_at       = ts ) TO lt_log.
        CATCH cx_uuid_error.
          ASSERT 1 = 2.
      ENDTRY.

      CLEAR: ls_create,
             lv_msg.
    ENDLOOP.

    IF lt_log IS NOT INITIAL.
      INSERT ztb_je_log FROM TABLE @lt_log.
      CLEAR lt_log.
    ENDIF.

    IF lt_je_h IS NOT INITIAL.
      MODIFY ztb_je_h FROM TABLE @lt_je_h.
      CLEAR lt_je_h.
    ENDIF.
  ENDMETHOD.


  METHOD clean_up.
    CLEAR: temp_key,
           temp_data,
           real_data.
  ENDMETHOD.


  METHOD convert_temp_to_data.
    IF real_data IS INITIAL.
      RETURN.
    ELSE.
      MOVE-CORRESPONDING real_data TO result KEEPING TARGET LINES.
    ENDIF.
  ENDMETHOD.


  METHOD convert_temp_to_final.
    DATA ls_final_key TYPE ty_final_key.

    IF temp_key IS INITIAL.
      RETURN.
    ENDIF.

    LOOP AT temp_key INTO FINAL(ls_temp_key).
      CONVERT KEY OF i_journalentrytp
              FROM ls_temp_key-pid
              TO FINAL(lv_root_key).

      ls_final_key-cid      = ls_temp_key-cid.
      ls_final_key-uuid_h   = ls_temp_key-uuid_h.
      ls_final_key-uuid_upl = ls_temp_key-uuid_upl.
      ls_final_key-enduser  = ls_temp_key-enduser.
      ls_final_key-cnt      = ls_temp_key-cnt.
      ls_final_key-bukrs    = lv_root_key-CompanyCode.
      ls_final_key-belnr    = lv_root_key-AccountingDocument.
      ls_final_key-gjahr    = lv_root_key-FiscalYear.

      APPEND ls_final_key TO result.
      CLEAR ls_final_key.
    ENDLOOP.
  ENDMETHOD.


  METHOD get_instance.
    IF go_instance IS NOT BOUND.
      go_instance = NEW #( ).
    ENDIF.
    result = go_instance.
  ENDMETHOD.


  METHOD set_return_data.
    temp_data = it_data.
    APPEND temp_data TO real_data.
    CLEAR temp_data.
  ENDMETHOD.


  METHOD set_temp_key.
    temp_key = it_temp_key.
  ENDMETHOD.


  METHOD write_log_approve.
    DATA lt_log TYPE TABLE OF ztb_je_log.

    GET TIME STAMP FIELD DATA(ts).

    LOOP AT it_header ASSIGNING FIELD-SYMBOL(<f_header>).
      TRY.
          APPEND VALUE #( uuid_log              = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( )
                          belnr                 = <f_header>-%data-JENumber
                          status                = 'A'
                          message_id            = '1'
                          message_des           = |Journal entry approved successfully.|
                          uuid_h                = <f_header>-%data-uuidh
                          uuid_upl              = <f_header>-%data-UuidUpl
                          end_user              = <f_header>-%data-EndUser
                          cnt                   = <f_header>-Cnt
                          created_by            = sy-uname
                          created_at            = ts
                          local_last_changed_by = sy-uname
                          local_last_changed_at = ts
                          last_changed_at       = ts ) TO lt_log.
        CATCH cx_uuid_error.
          ASSERT 1 = 2.
      ENDTRY.

    ENDLOOP.

    IF lt_log IS NOT INITIAL.
      INSERT ztb_je_log FROM TABLE @lt_log.
      CLEAR lt_log.
    ENDIF.
  ENDMETHOD.


  METHOD write_log_reject.
    DATA lt_log TYPE TABLE OF ztb_je_log.

    GET TIME STAMP FIELD DATA(ts).

    LOOP AT it_header ASSIGNING FIELD-SYMBOL(<f_header>).
      TRY.
          APPEND VALUE #( uuid_log              = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( )
                          belnr                 = <f_header>-%data-JENumber
                          status                = 'R'
                          message_id            = '2'
                          message_des           = |Journal entry rejected with reason xxxxxx|
                          uuid_h                = <f_header>-%data-uuidh
                          uuid_upl              = <f_header>-%data-UuidUpl
                          end_user              = <f_header>-%data-EndUser
                          cnt                   = <f_header>-Cnt
                          created_by            = sy-uname
                          created_at            = ts
                          local_last_changed_by = sy-uname
                          local_last_changed_at = ts
                          last_changed_at       = ts ) TO lt_log.
        CATCH cx_uuid_error.
          ASSERT 1 = 2.
      ENDTRY.

    ENDLOOP.

    IF lt_log IS NOT INITIAL.
      INSERT ztb_je_log FROM TABLE @lt_log.
      CLEAR lt_log.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
