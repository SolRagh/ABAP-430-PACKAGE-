CLASS zcl_13_types DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES ty_v_demo_01 TYPE string.
    TYPES ty_s_demo_01 TYPE /dmo/connection.
    TYPES ty_t_demo_01 TYPE TABLE OF /dmo/carrier.
    CLASS-DATA gv_demo_01 TYPE string.
    DATA mv_demo_01 TYPE string.
    CONSTANTS gc_demo_01 TYPE string VALUE 'ABCD'.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_types IMPLEMENTATION.
ENDCLASS.
