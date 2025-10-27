CLASS zcl_je_validation DEFINITION
 PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES ls_excel TYPE STRUCTURE FOR READ RESULT zr_upl_je\\JournalEntryItem.

    METHODS: validate
      IMPORTING
        ls_data TYPE ls_excel
      EXPORTING
        result  TYPE string.
  PROTECTED SECTION.
  PRIVATE SECTION.
    METHODS check_bc
      IMPORTING
        i_budgetcategoryid TYPE zr_je_i-budgetcategoryid
      RETURNING
        VALUE(r_result)    TYPE int2.
    METHODS check_grant
      IMPORTING
        i_grantid       TYPE zr_je_i-grantid
      RETURNING
        VALUE(r_result) TYPE int2.
    METHODS check_glacc
      IMPORTING
        i_glacc         TYPE zr_je_i-hkont
      RETURNING
        VALUE(r_result) TYPE int2.

ENDCLASS.



CLASS ZCL_JE_VALIDATION IMPLEMENTATION.


  METHOD check_bc.

    IF i_budgetcategoryid IS INITIAL.
      r_result = '001'.
    ELSE.

    ENDIF.


  ENDMETHOD.


  METHOD check_glacc.
    IF i_glacc IS INITIAL.
      r_result = '001'.
    ELSE.

    ENDIF.
  ENDMETHOD.


  METHOD check_grant.

    IF i_grantid IS INITIAL.
      r_result = '001'.
    ELSE.

    ENDIF.

  ENDMETHOD.


  METHOD validate.
    DATA lv_check_bc    TYPE int2 VALUE IS INITIAL.
    DATA lv_check_grant TYPE int2 VALUE IS INITIAL.
    DATA lv_check_glacc TYPE int2 VALUE IS INITIAL.

    lv_check_bc    = check_bc( i_budgetcategoryid = ls_data-BudgetCategoryID ).
    lv_check_grant = check_grant( ls_data-grantid ).
    lv_check_glacc = check_glacc( ls_data-hkont ).

    IF lv_check_bc IS NOT INITIAL.
      MESSAGE ID 'ZJE_BC_MSG' TYPE 'I' NUMBER lv_check_bc
              INTO result.
    ELSEIF lv_check_grant IS NOT INITIAL.
      MESSAGE ID 'ZJE_GRA_MSG' TYPE 'I' NUMBER lv_check_grant
              INTO result.
    ELSEIF lv_check_glacc IS NOT INITIAL.
      MESSAGE ID 'ZJE_GLACC_MSG' TYPE 'I' NUMBER lv_check_glacc
              INTO result.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
