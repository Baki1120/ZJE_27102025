CLASS zcl_test_glmapping DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    INTERFACES if_rap_query_provider.

    TYPES t_business_data TYPE TABLE OF zsc_gl_mapping=>tys_yy_1_gl_mappingtype.

    METHODS get_data
      IMPORTING
        top              TYPE i OPTIONAL
        skip             TYPE i OPTIONAL

      EXPORTING
        et_business_data TYPE t_business_data.

ENDCLASS.



CLASS ZCL_TEST_GLMAPPING IMPLEMENTATION.


  METHOD get_data.
    " Variables for http_client and client_proxy
    DATA:
      lo_http_client  TYPE REF TO if_web_http_client,
      lo_client_proxy TYPE REF TO /iwbep/if_cp_client_proxy,
      lo_request      TYPE REF TO /iwbep/if_cp_request_read_list,
      lo_response     TYPE REF TO /iwbep/if_cp_response_read_lst,
      lt_mapping      TYPE STANDARD TABLE OF ztb_gl_mapping.


    TRY.
        DATA(lo_destination) = cl_http_destination_provider=>create_by_comm_arrangement(
                               comm_scenario  = 'YY1_GL_MAPPING'                   " Communication Scenario
                               comm_system_id = '0M5J2B6'                          " Communication System
                               service_id     = 'YY1_CONSUMPTIOMODEL_REST' ).      " Outbound Service ID


        TRY.
            lo_http_client = cl_web_http_client_manager=>create_by_http_destination( lo_destination ).
          CATCH cx_web_http_client_error.
            "handle exception
        ENDTRY.

        TRY.


            lo_client_proxy = /iwbep/cl_cp_factory_remote=>create_v2_remote_proxy(
                                  is_proxy_model_key       = VALUE #( repository_id       = 'DEFAULT'
                                                                      proxy_model_id      = 'Z_GLMAPPING_001'
                                                                      proxy_model_version = '0001' )
                                  io_http_client           = lo_http_client
                                  iv_relative_service_root = '/sap/opu/odata/sap/YY1_GL_MAPPING_CDS' ).
          CATCH /iwbep/cx_gateway cx_web_http_client_error.
            "handle exception
        ENDTRY.


        ASSERT lo_http_client IS BOUND .


        " 3. Navigate to the resource and create a request for the read operation
        TRY.
            lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_GL_MAPPING' )->create_request_for_read( ).
          CATCH /iwbep/cx_gateway.
            "handle exception
        ENDTRY.
        TRY.

            IF top > 0.
              lo_request->set_top( top )->set_skip( skip ).
            ENDIF.

          CATCH /iwbep/cx_gateway.
            "handle exception
        ENDTRY.

        " 4. Execute the request and retrieve the business data
        TRY.
            lo_response = lo_request->execute( ).
          CATCH /iwbep/cx_cp_remote /iwbep/cx_gateway.
            "handle exception
        ENDTRY.
        TRY.
            lo_response->get_business_data( IMPORTING et_business_data = et_business_data ).
            CLEAR lt_mapping.

            LOOP AT et_business_data ASSIGNING FIELD-SYMBOL(<f_data>).
              APPEND VALUE #(
                  sap_uuid = <f_data>-sap_uuid
                  rcuhflag = <f_data>-rcuhflag
                  bctype = <f_data>-bctype
                  grantid = <f_data>-grant_id
                  budgetcategory = <f_data>-budget_category
                  budgetcategorydescription = <f_data>-budget_category_descriptio
                  sponsoredclass = <f_data>-sponsored_class
                  glaccount_bukrs = <f_data>-glaccount_bukrs
                  glaccount_saknr = <f_data>-glaccount_saknr
                  active = <f_data>-active
                  sap_createddatetime = <f_data>-sap_created_date_time
                  sap_createdbyuser = <f_data>-sap_created_by_user
                  sap_lastchangeddatetime = <f_data>-sap_last_changed_date_time
                  sap_lastchangedbyuser = <f_data>-sap_created_by_user
                  sap_lifecyclestatus = <f_data>-sap_lifecycle_status
                  uniqueid = <f_data>-unique_id
               ) TO lt_mapping.
            ENDLOOP.

            IF NOT lt_mapping IS INITIAL.
              DELETE FROM ztb_gl_mapping.
              MODIFY ztb_gl_mapping FROM TABLE @lt_mapping.
              COMMIT WORK.
            ENDIF.


          CATCH /iwbep/cx_gateway.
            "handle exception
        ENDTRY.

      CATCH cx_http_dest_provider_error.
        "handle exception
    ENDTRY.

  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.

*    DATA business_data TYPE TABLE OF zsc_gl_mapping=>tys_yy_1_gl_mappingtype.
*
*    TRY.
*        get_data(
*
*          IMPORTING
*            et_business_data  = business_data
*          ) .
*        out->write( business_data ).
*
*      CATCH cx_root INTO DATA(exception).
*        out->write( cl_message_helper=>get_latest_t100_exception( exception )->if_message~get_text( ) ).
*
*    ENDTRY.

    SELECT SINGLE GrantID
        FROM I_GrantStdVH

        where GrantID = '00000000000002000220' INTO @data(lv_grant).

        out->write( |{ lv_grant ALPHA = OUT }| ).

  ENDMETHOD.


  METHOD if_rap_query_provider~select.
    DATA business_data TYPE t_business_data.
    DATA(top)     = io_request->get_paging( )->get_page_size( ).
    DATA(skip)    = io_request->get_paging( )->get_offset( ).
    DATA(requested_fields)  = io_request->get_requested_elements( ).
    DATA(sort_order)    = io_request->get_sort_elements( ).


    CLEAR: business_data.

    TRY.

        get_data(

          EXPORTING
                     top               = CONV i( top )
                     skip              = CONV i( skip )
          IMPORTING
            et_business_data  = business_data
          ) .

        io_response->set_total_number_of_records( lines( business_data ) ).
        io_response->set_data( business_data ).

      CATCH cx_root INTO DATA(exception).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exception )->if_message~get_longtext( ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
