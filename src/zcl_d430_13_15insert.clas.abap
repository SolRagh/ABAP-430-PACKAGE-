CLASS zcl_d430_13_15insert DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_13_15insert IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA ls_z00depment TYPE z00depment.
    ls_z00depment-id = 'FINANCE'.
    ls_z00depment-description = 'Finance'.
    INSERT INTO z00depment VALUES @ls_z00depment. "Schreiben in die Datenbank

  ENDMETHOD.
ENDCLASS.
