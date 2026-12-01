CLASS zcl_d430_13_02strukturen DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_13_02strukturen IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.






    DATA ls_demo_01 TYPE z00_s_demo_02.

    ls_demo_01-col1 = '1234'.
    ls_demo_01-col2 = '1234'.
    ls_demo_01-col3 = '1234'.
    ls_demo_01-col4-col20 = 'ABCDE'.
    ls_demo_01-col4-col21 = 'ABCDE'.

    out->write(  ls_demo_01 ).
    out->write(  '-------------------------------' ).


    DATA ls_demo_02 TYPE z00_s_demo_03.

    ls_demo_02-col1 = '1234'.
    ls_demo_02-col2 = '1234'.
    ls_demo_02-col3 = '1234'.
    ls_demo_02-col20 = 'ABCDE'.
    ls_demo_02-col21 = 'ABCDE'.

    out->write(  ls_demo_02 ).


    DATA ls_demo_03 TYPE z00_s_demo_04.


    ls_demo_03-col1 = '1234'.
    ls_demo_03-col2 = '1234'.
    ls_demo_03-col3 = '1234'.

    ls_demo_03-col20 = 'ABCDE'.        "Variante 1
    ls_demo_03-col21 = 'ABCDE'.        "Variante 1

    ls_demo_03-col4-col20 = 'ABCDE'.   "Variante 2
    ls_demo_03-col4-col21 = 'ABCDE'.   "Variante 2

    out->write(  '-------------------------------' ).
    out->write(  ls_demo_03 ).
    out->write(  '-------------------------------' ).
    out->write( ls_demo_03-col4 ).





  ENDMETHOD.
ENDCLASS.
