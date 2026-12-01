CLASS zcl_d430_13_11function_154 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_d430_13_11function_154 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DATA lv_user TYPE  cl_abap_context_info=>ty_user_name VALUE 'CB9980000012'.
*    DATA(today) = cl_abap_context_info=>get_system_date( ).
     "Falsch
*    DATA(language) = cl_abap_context_info=>get_user_language_iso_format(
*                       iv_buser = lv_user ).

    DATA(language) = cl_abap_context_info=>get_user_language_abap_format(
                       iv_buser = lv_user
                     ).


    DATA(user) = cl_abap_context_info=>get_user_alias(  ).

    SELECT FROM z00_c_par_parent_153( language = @language, firstflightdate = '20251205' )
           FIELDS * INTO TABLE @DATA(lt_result).


    out->write( lt_result ).


  ENDMETHOD.
ENDCLASS.
