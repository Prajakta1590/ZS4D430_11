CLASS zcl_11_intro DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_11_intro IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA var TYPE /lrn/s4d430_ind.


    SELECT FROM /lrn/s4d430_ind FIELDS * INTO TABLE @DATA(result).

    OUT->write( result ).

  ENDMETHOD.
ENDCLASS.
