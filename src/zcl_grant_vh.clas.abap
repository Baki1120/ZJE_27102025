CLASS zcl_grant_vh DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
    INTERFACES if_rap_query_provider.

    TYPES t_business_data TYPE TABLE OF zi_grant_vh.

ENDCLASS.



CLASS ZCL_GRANT_VH IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD if_rap_query_provider~select.
    DATA business_data TYPE t_business_data.
    DATA lt_page       TYPE t_business_data.
    DATA lv_orderby    TYPE string.

    IF NOT io_request->is_data_requested( ).
      RETURN.
    ENDIF.

    DATA(top)     = io_request->get_paging( )->get_page_size( ).
    DATA(skip)    = io_request->get_paging( )->get_offset( ).
    DATA(lt_sort) = io_request->get_sort_elements( ).

    IF top < 0.
      top = 1.
    ENDIF.

    LOOP AT lt_sort ASSIGNING FIELD-SYMBOL(<f_sort>).
      IF <f_sort>-descending = abap_true.
        lv_orderby = |'{ lv_orderby } { <f_sort>-element_name } DESCENDING '|.
      ELSE.
        lv_orderby = |'{ lv_orderby } { <f_sort>-element_name } ASCENDING '|.
      ENDIF.
    ENDLOOP.

    IF lv_orderby IS INITIAL.
      lv_orderby = 'GrantID'.
    ENDIF.

    DATA(lv_conditions) = io_request->get_filter( )->get_as_sql_string( ).
    CLEAR: business_data,
           lt_page.

    SELECT * FROM I_GrantStdVH
      WHERE (lv_conditions)
      ORDER BY (lv_orderby)
      INTO CORRESPONDING FIELDS OF TABLE @business_data.
*          UP TO @top ROWS OFFSET @skip .

    IF lines( business_data ) > 1.
      LOOP AT business_data ASSIGNING FIELD-SYMBOL(<f_row>) FROM skip + 1 TO skip + top.
        <f_row>-GrantID = |{ <f_row>-GrantID ALPHA = OUT }|.
        APPEND <f_row> TO lt_page.
      ENDLOOP.
    ELSE.
      lt_page = business_data.
    ENDIF.

    io_response->set_data( lt_page ).
    NEW zcl_test_glmapping( )->get_data( ).

    IF io_request->is_total_numb_of_rec_requested( ).
      io_response->set_total_number_of_records( lines( business_data ) ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.
