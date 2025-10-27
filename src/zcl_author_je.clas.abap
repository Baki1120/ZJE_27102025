CLASS zcl_author_je DEFINITION
  PUBLIC FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS check_approve
      IMPORTING !action TYPE zapprove
      CHANGING  c_allow TYPE abap_boolean.

    METHODS check_submit
      IMPORTING !action TYPE zsubmit
      CHANGING  c_allow TYPE abap_boolean.
ENDCLASS.



CLASS ZCL_AUTHOR_JE IMPLEMENTATION.


  METHOD check_approve.
    AUTHORITY-CHECK OBJECT 'Z_JE_A'
                    ID 'ACTVT'    FIELD '03'
                    ID 'ZAPPROVE' FIELD action.

    IF sy-subrc = 0.
      c_allow = abap_true.
    ELSE.
      c_allow = abap_false.
    ENDIF.
  ENDMETHOD.


  METHOD check_submit.
    AUTHORITY-CHECK OBJECT 'Z_JE_S'
                    ID 'ACTVT'   FIELD '03'
                    ID 'ZSUBMIT' FIELD action.

    IF sy-subrc = 0.
      c_allow = abap_true.
    ELSE.
      c_allow = abap_false.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
