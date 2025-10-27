CLASS zcl_je_set_global_var DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    CLASS-DATA: gv_uuid_h TYPE sysuuid_x16 .
    CLASS-METHODS: get_uuid_h
      RETURNING VALUE(r_uuid_h) TYPE sysuuid_x16,
      set_uuid_h
        IMPORTING uuid_h TYPE sysuuid_x16,
      clear_uuid_h.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_JE_SET_GLOBAL_VAR IMPLEMENTATION.


  METHOD clear_uuid_h.
    CLEAR gv_uuid_h.
  ENDMETHOD.


  METHOD get_uuid_h.
    r_uuid_h = gv_uuid_h.
  ENDMETHOD.


  METHOD set_uuid_h.
    gv_uuid_h = uuid_h.
  ENDMETHOD.
ENDCLASS.
