CLASS zcl_exam11_insert_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_exam11_insert_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
   DELETE FROM zexam11_acmat.
    INSERT zexam11_acmat FROM TABLE @( VALUE #(
      ( matid = 'MAT001' factory_warehouse = '1010' quant_warehouse = 100 unit_meas = 'M3' )
      ( matid = 'MAT002' factory_warehouse = '1010' quant_warehouse = 200 unit_meas = 'M3' )
      ( matid = 'MAT003' factory_warehouse = '1020' quant_warehouse = 300 unit_meas = 'M3' )
      ( matid = 'MAT004' factory_warehouse = '1010' quant_warehouse = 400 unit_meas = 'M3' )
      ( matid = 'MAT005' factory_warehouse = '1030' quant_warehouse = 500 unit_meas = 'M3' )
      ( matid = 'MAT006' factory_warehouse = '1030' quant_warehouse = 600 unit_meas = 'M3' )
      ( matid = 'MAT007' factory_warehouse = '1030' quant_warehouse = 700 unit_meas = 'M3' )
      ( matid = 'MAT008' factory_warehouse = '1040' quant_warehouse = 700 unit_meas = 'M3' )
      ( matid = 'MAT009' factory_warehouse = '1020' quant_warehouse = 700 unit_meas = 'M3' )
      ( matid = 'MAT010' factory_warehouse = '1040' quant_warehouse = 700 unit_meas = 'M3' )
    ) ).
    out->write( |Records inserted: { sy-dbcnt }| ).
  ENDMETHOD.
ENDCLASS.
