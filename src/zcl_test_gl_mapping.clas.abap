CLASS zcl_test_gl_mapping DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_GL_MAPPING IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.



    DELETE FROM ztb_upl_je.
    DELETE FROM ztb_upl_jed.
    DELETE FROM ztb_je_h.
    DELETE FROM ztb_je_hd.
    DELETE FROM ztb_je_i.
    DELETE FROM ztb_je_id.
    DELETE FROM ztb_je_log.
    DELETE FROM ztb_je_logd.
    COMMIT WORK.
    out->write( 'Thanh cong'
    ).


*DATA:
* lo_filter_factory   TYPE REF TO /iwbep/if_cp_filter_factory,
* lo_filter_node_1    TYPE REF TO /iwbep/if_cp_filter_node,
* lo_filter_node_2    TYPE REF TO /iwbep/if_cp_filter_node,
* lo_filter_node_root TYPE REF TO /iwbep/if_cp_filter_node,
* lt_range_SAP_UUID TYPE RANGE OF sysuuid_x16,
* lt_range_RCUHFLAG TYPE RANGE OF <element_name>.



*    TRY.
*        " Create HTTP client==========================================================================
*        DATA(lo_destination) = cl_http_destination_provider=>create_by_comm_arrangement(
*                                  comm_scenario  = 'YY1_GL_MAPPING'
*                                  comm_system_id = '0M5J2B6'
*                            service_id     = 'YY1_CONSUMPTIOMODEL_REST'
*                                ).
*        "==============================================================================================
*        "Create HTTP_CLIENT
*        lo_http_client = cl_web_http_client_manager=>create_by_http_destination(
*                                                        i_destination = lo_destination ).
*        "==============================================================================================
*        lo_client_proxy = /iwbep/cl_cp_factory_remote=>create_v2_remote_proxy(
*          EXPORTING
*             is_proxy_model_key       = VALUE #( repository_id       = 'DEFAULT'
*                                                 proxy_model_id      = 'Z_GLMAPPING_001'
*                                                 proxy_model_version = '0001' )
*            io_http_client             = lo_http_client
*            iv_relative_service_root   = '/sap/opu/odata/sap/YY1_GL_MAPPING_CDS' ).
*
*        ASSERT lo_http_client IS BOUND.
*
*        " Set entity key================================================================================
*        ls_entity_key = VALUE #(
*                  sap_uuid  = '15058895C0A11EDFB8A1A62711B8DDE2' ).
*        "================================================================================================
*        " Navigate to the resource=======================================================================
*        lo_resource = lo_client_proxy->create_resource_for_entity_set( 'YY_1_GL_MAPPING' )->navigate_with_key( ls_entity_key ).
*        "================================================================================================
*        " Execute the request and retrieve the business data
*        lo_response = lo_resource->create_request_for_read( )->execute( ).
*        "================================================================================================
*        lo_response->get_business_data( IMPORTING es_business_data = ls_business_data ).
*        out->write( ls_business_data ).
*      CATCH /iwbep/cx_cp_remote INTO DATA(lx_remote).
*        " Handle remote Exception
*        " It contains details about the problems of your http(s) connection
*        out->write( lx_remote->get_longtext( ) ) .
*      CATCH /iwbep/cx_gateway INTO DATA(lx_gateway).
*        " Handle Exception
*        out->write( lx_gateway->get_longtext( ) ) .
*      CATCH cx_web_http_client_error INTO DATA(lx_web_http_client_error) .
*        " Handle Exception
*        out->write( lx_web_http_client_error->get_longtext( ) ) .
*        RAISE SHORTDUMP lx_web_http_client_error.
*      CATCH cx_fp_fdp_error cx_fp_ads_util cx_http_dest_provider_error  INTO DATA(ex) .
*        out->write( ex->get_longtext( ) ) .
*    ENDTRY.
  ENDMETHOD.
ENDCLASS.
