CLASS zcl_call_glmapping DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    INTERFACES if_rap_query_provider.

    METHODS get_gl IMPORTING budget_category TYPE zsc_gl_mapping=>tys_yy_1_gl_mappingtype-budget_category
                             grant_id        TYPE zsc_gl_mapping=>tys_yy_1_gl_mappingtype-grant_id
                   EXPORTING glaccount       TYPE zsc_gl_mapping=>tys_yy_1_gl_mappingtype-glaccount_saknr
                             sponsoredclass  TYPE zsc_gl_mapping=>tys_yy_1_gl_mappingtype-sponsored_class
                             !message        TYPE string.

    TYPES t_business_data TYPE TABLE OF zsc_gl_mapping=>tys_yy_1_gl_mappingtype.

    METHODS get_gl_table
      IMPORTING filter_cond        TYPE if_rap_query_filter=>tt_name_range_pairs OPTIONAL
                !top               TYPE i OPTIONAL
                !skip              TYPE i OPTIONAL
                is_data_requested  TYPE abap_bool
                is_count_requested TYPE abap_bool
      EXPORTING business_data      TYPE t_business_data
                !message           TYPE string
                !count             TYPE int8
      RAISING   /iwbep/cx_cp_remote
                /iwbep/cx_gateway
                cx_web_http_client_error
                cx_http_dest_provider_error.

    METHODS get_all_gl
      EXPORTING business_data TYPE t_business_data
                !message      TYPE string.

ENDCLASS.



CLASS ZCL_CALL_GLMAPPING IMPLEMENTATION.


  METHOD get_all_gl.
    DATA lo_http_client  TYPE REF TO if_web_http_client.
    DATA lo_client_proxy TYPE REF TO /iwbep/if_cp_client_proxy.
    DATA lo_request      TYPE REF TO /iwbep/if_cp_request_read_list.
    DATA lo_response     TYPE REF TO /iwbep/if_cp_response_read_lst.

    CLEAR: message,
           business_data.

    TRY.

        FINAL(lo_destination) = cl_http_destination_provider=>create_by_comm_arrangement(
                                    comm_scenario  = 'YY1_GL_MAPPING'                   " Communication Scenario
                                    comm_system_id = '0M5J2B6'                          " Communication System
                                    service_id     = 'YY1_CONSUMPTIOMODEL_REST' ).      " Outbound Service ID

        lo_http_client = cl_web_http_client_manager=>create_by_http_destination( lo_destination ).

        lo_client_proxy = /iwbep/cl_cp_factory_remote=>create_v2_remote_proxy(
                              is_proxy_model_key       = VALUE #( repository_id       = 'DEFAULT'
                                                                  proxy_model_id      = 'Z_GLMAPPING_001'
                                                                  proxy_model_version = '0001' )
                              io_http_client           = lo_http_client
                              iv_relative_service_root = '/sap/opu/odata/sap/YY1_GL_MAPPING_CDS' ).

        ASSERT lo_http_client IS BOUND.

        " Navigate to the resource and create a request for the read operation
        lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_GL_MAPPING' )->create_request_for_read( ).

        " Execute the request and retrieve the business data
        lo_response = lo_request->execute( ).
        lo_response->get_business_data( IMPORTING et_business_data = business_data ).

      CATCH /iwbep/cx_cp_remote INTO FINAL(lx_remote).
        message = lx_remote->get_text( ).
      CATCH /iwbep/cx_gateway INTO FINAL(lx_gateway).
        message = lx_gateway->get_text( ).
      CATCH cx_web_http_client_error INTO FINAL(lx_web_http_client_error).
        message = lx_web_http_client_error->get_text( ).
      CATCH cx_http_dest_provider_error INTO FINAL(lx_provider_error).
        message = lx_provider_error->get_text( ).
    ENDTRY.

    IF message IS NOT INITIAL.
      RETURN.
    ENDIF.

    DELETE business_data WHERE active IS INITIAL .

    IF business_data IS NOT INITIAL AND message IS INITIAL.
      message = |Success|.
    ELSEIF business_data IS INITIAL AND message IS INITIAL.
      message = |Not found|.
    ENDIF.
  ENDMETHOD.


  METHOD get_gl.
    DATA lt_business_data         TYPE TABLE OF zsc_gl_mapping=>tys_yy_1_gl_mappingtype.
    DATA lo_http_client           TYPE REF TO if_web_http_client.
    DATA lo_client_proxy          TYPE REF TO /iwbep/if_cp_client_proxy.
    DATA lo_request               TYPE REF TO /iwbep/if_cp_request_read_list.
    DATA lo_response              TYPE REF TO /iwbep/if_cp_response_read_lst.

    DATA lo_filter_factory        TYPE REF TO /iwbep/if_cp_filter_factory.
    DATA lt_range_budget_category TYPE RANGE OF zsc_gl_mapping=>tys_yy_1_gl_mappingtype-budget_category.
    DATA lt_range_flag            TYPE RANGE OF zsc_gl_mapping=>tys_yy_1_gl_mappingtype-rcuhflag.
    DATA lo_filter_node_1         TYPE REF TO /iwbep/if_cp_filter_node.
*    DATA lo_filter_node_2         TYPE REF TO /iwbep/if_cp_filter_node.
    DATA lo_filter_node_root      TYPE REF TO /iwbep/if_cp_filter_node.

    CLEAR: message,
           glaccount,
           sponsoredclass.

    TRY.

        FINAL(lo_destination) = cl_http_destination_provider=>create_by_comm_arrangement(
                                    comm_scenario  = 'YY1_GL_MAPPING'                   " Communication Scenario
                                    comm_system_id = '0M5J2B6'                          " Communication System
                                    service_id     = 'YY1_CONSUMPTIOMODEL_REST' ).      " Outbound Service ID

        lo_http_client = cl_web_http_client_manager=>create_by_http_destination( lo_destination ).

        lo_client_proxy = /iwbep/cl_cp_factory_remote=>create_v2_remote_proxy(
                              is_proxy_model_key       = VALUE #( repository_id       = 'DEFAULT'
                                                                  proxy_model_id      = 'Z_GLMAPPING_001'
                                                                  proxy_model_version = '0001' )
                              io_http_client           = lo_http_client
                              iv_relative_service_root = '/sap/opu/odata/sap/YY1_GL_MAPPING_CDS' ).

        ASSERT lo_http_client IS BOUND.

        " Navigate to the resource and create a request for the read operation
        lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_GL_MAPPING' )->create_request_for_read( ).

        " Create the filter tree
        lo_filter_factory = lo_request->create_filter_factory( ).




        lt_range_budget_category = VALUE #( ( sign = 'I' option = 'EQ' low = budget_category ) ).
        lt_range_flag = VALUE #( ( sign = 'I' option = 'EQ' low = 'R' )
                                 ( sign = 'I' option = 'EQ' low = 'U' )  ).

        lo_filter_node_1 = lo_filter_factory->create_by_range( iv_property_path = 'BUDGET_CATEGORY'
                                                               it_range         = lt_range_budget_category ).

*        lo_filter_node_2 = lo_filter_node_1->and( io_filter_node = lo_filter_factory->create_by_range(
*                                                                       iv_property_path = 'RCUHFLAG'
*                                                                       it_range         = lt_range_flag ) ).
        IF lo_filter_node_root IS INITIAL.
          lo_filter_node_root = lo_filter_node_1.
        ELSE.
          lo_filter_node_root = lo_filter_node_root->and( lo_filter_node_1 ).
        ENDIF.

        IF lo_filter_node_root IS NOT INITIAL.
          lo_request->set_filter( lo_filter_node_root ).
        ENDIF.

        lo_request->set_top( 50 )->set_skip( 0 ).

        " Execute the request and retrieve the business data
        lo_response = lo_request->execute( ).
        lo_response->get_business_data( IMPORTING et_business_data = lt_business_data ).

      CATCH /iwbep/cx_cp_remote INTO FINAL(lx_remote).
        message = lx_remote->get_text( ).
      CATCH /iwbep/cx_gateway INTO FINAL(lx_gateway).
        message = lx_gateway->get_text( ).
      CATCH cx_web_http_client_error INTO FINAL(lx_web_http_client_error).
        message = lx_web_http_client_error->get_text( ).
      CATCH cx_http_dest_provider_error INTO FINAL(lx_provider_error).
        message = lx_provider_error->get_text( ).
    ENDTRY.

    DELETE lt_business_data WHERE active IS INITIAL.

    IF message IS NOT INITIAL.
      RETURN.
    ELSEIF lt_business_data IS INITIAL AND message IS INITIAL.
      message = |Not found|.
      RETURN.
    ENDIF.

    IF line_exists( lt_business_data[ grant_id = grant_id ] ).
      glaccount = lt_business_data[ grant_id = grant_id ]-glaccount_saknr.
      sponsoredclass = lt_business_data[ grant_id = grant_id ]-sponsored_class.
      message = |Success|.
    ELSE.

      LOOP AT lt_business_data ASSIGNING FIELD-SYMBOL(<f_data>)
           WHERE budget_category = budget_category.
        glaccount = <f_data>-glaccount_saknr.
        sponsoredclass = <f_data>-sponsored_class.
        message = |Success|.
      ENDLOOP.

      IF sy-subrc <> 0.
        message = |Not found|.
      ENDIF.

    ENDIF.
  ENDMETHOD.


  METHOD get_gl_table.
    DATA lo_http_client      TYPE REF TO if_web_http_client.
    DATA lo_client_proxy     TYPE REF TO /iwbep/if_cp_client_proxy.
    DATA lo_request          TYPE REF TO /iwbep/if_cp_request_read_list.
    DATA lo_response         TYPE REF TO /iwbep/if_cp_response_read_lst.

    DATA lo_filter_factory   TYPE REF TO /iwbep/if_cp_filter_factory.
    DATA lo_filter_node_1    TYPE REF TO /iwbep/if_cp_filter_node.
    DATA lo_filter_node_root TYPE REF TO /iwbep/if_cp_filter_node.

    CLEAR: message,
           business_data.

    TRY.

        FINAL(lo_destination) = cl_http_destination_provider=>create_by_comm_arrangement(
                                    comm_scenario  = 'YY1_GL_MAPPING'                   " Communication Scenario
                                    comm_system_id = '0M5J2B6'                          " Communication System
                                    service_id     = 'YY1_CONSUMPTIOMODEL_REST' ).      " Outbound Service ID

        lo_http_client = cl_web_http_client_manager=>create_by_http_destination( lo_destination ).

        lo_client_proxy = /iwbep/cl_cp_factory_remote=>create_v2_remote_proxy(
                              is_proxy_model_key       = VALUE #( repository_id       = 'DEFAULT'
                                                                  proxy_model_id      = 'Z_GLMAPPING_001'
                                                                  proxy_model_version = '0001' )
                              io_http_client           = lo_http_client
                              iv_relative_service_root = '/sap/opu/odata/sap/YY1_GL_MAPPING_CDS' ).

        ASSERT lo_http_client IS BOUND.

*        " Navigate to the resource and create a request for the read operation
*        lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_GL_MAPPING' )->create_request_for_read( ).
*
*        " Create the filter tree
*        lo_filter_factory = lo_request->create_filter_factory( ).
*
*        LOOP AT filter_cond INTO FINAL(filter_condition).
*          lo_filter_node_1 = lo_filter_factory->create_by_range( iv_property_path = filter_condition-name
*                                                                 it_range         = filter_condition-range ).
*          IF lo_filter_node_root IS INITIAL.
*            lo_filter_node_root = lo_filter_node_1.
*          ELSE.
*            lo_filter_node_root = lo_filter_node_root->and( lo_filter_node_1 ).
*          ENDIF.
*        ENDLOOP.
*
*        IF lo_filter_node_root IS NOT INITIAL.
*          lo_request->set_filter( lo_filter_node_root ).
*        ENDIF.
*
*        IF is_data_requested = abap_true.
*          lo_request->set_skip( skip ).
*          IF top > 0.
*            lo_request->set_top( top ).
*          ENDIF.
*        ENDIF.
*
*        IF is_count_requested = abap_true.
*          lo_request->request_count( ).
*        ENDIF.
*
*        IF is_data_requested = abap_false.
*          lo_request->request_no_business_data( ).
*        ENDIF.
*
*        " Execute the request and retrieve the business data and count if requested
*        lo_response = lo_request->execute( ).
*
*        IF is_data_requested = abap_true.
*          lo_response->get_business_data( IMPORTING et_business_data = business_data ).
*        ENDIF.
*
*        IF is_count_requested = abap_true.
*          count = lo_response->get_count( ).
*        ENDIF.

        " 3. Navigate to the resource and create a request for the read operation
        lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_GL_MAPPING' )->create_request_for_read( ).
        lo_request->set_top( 20 )->set_skip( 0 ).

        " 4. Execute the request and retrieve the business data
        lo_response = lo_request->execute( ).
        lo_response->get_business_data( IMPORTING et_business_data = business_data ).


      CATCH /iwbep/cx_cp_remote INTO FINAL(lx_remote).
        message = lx_remote->get_text( ).
      CATCH /iwbep/cx_gateway INTO FINAL(lx_gateway).
        message = lx_gateway->get_text( ).
      CATCH cx_web_http_client_error INTO FINAL(lx_web_http_client_error).
        message = lx_web_http_client_error->get_text( ).
      CATCH cx_http_dest_provider_error INTO FINAL(lx_provider_error).
        message = lx_provider_error->get_text( ).

    ENDTRY.

    DELETE business_data WHERE active IS INITIAL.

    IF message IS INITIAL AND business_data IS NOT INITIAL.
      message = |Success|.
    ELSEIF message IS INITIAL AND business_data IS INITIAL.
      message = |Not found|.
    ENDIF.
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
    DATA lv_budget_category TYPE zsc_gl_mapping=>tys_yy_1_gl_mappingtype-budget_category.
    DATA lv_grant_id        TYPE zsc_gl_mapping=>tys_yy_1_gl_mappingtype-grant_id.
    DATA lv_glaccount       TYPE zsc_gl_mapping=>tys_yy_1_gl_mappingtype-glaccount_saknr.
    DATA lv_message         TYPE string.

    DATA(lo_get_gl) = NEW zcl_call_glmapping( ).

    lv_budget_category = '0012'.
    lv_grant_id = '7001'.

    lo_get_gl->get_gl( EXPORTING budget_category = lv_budget_category
                                 grant_id        = lv_grant_id
                       IMPORTING glaccount       = lv_glaccount
                                 message         = lv_message ).

    out->write( |GL Account = { lv_glaccount }| ).
    out->write( |Message = { lv_message }| ).
    out->write( |=========================| ).
  ENDMETHOD.


  METHOD if_rap_query_provider~select.
    DATA business_data TYPE t_business_data.
    DATA count         TYPE int8.
    DATA message       TYPE string.


    CLEAR: business_data.

    FINAL(top)  = io_request->get_paging( )->get_page_size( ).
    FINAL(skip) = io_request->get_paging( )->get_offset( ).
    FINAL(sort) = io_request->get_sort_elements( ).

    TRY.

        FINAL(filter_condition) = io_request->get_filter( )->get_as_ranges( ).

        get_gl_table( EXPORTING filter_cond        = filter_condition
                                top                = CONV i( top )
                                skip               = CONV i( skip )
                                is_data_requested  = io_request->is_data_requested( )
                                is_count_requested = io_request->is_total_numb_of_rec_requested( )
                      IMPORTING business_data      = business_data
                                message            = message
                                count              = count ).

        IF io_request->is_data_requested( ).
          io_response->set_data( business_data ).
        ENDIF.

        IF io_request->is_total_numb_of_rec_requested( ).
          io_response->set_total_number_of_records( lines( business_data ) ).
        ENDIF.

      CATCH /iwbep/cx_cp_remote.
      CATCH /iwbep/cx_gateway.
      CATCH cx_web_http_client_error.
      CATCH cx_http_dest_provider_error.
      CATCH cx_rap_query_filter_no_range.
        " handle exception
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
