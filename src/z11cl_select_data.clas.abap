CLASS z11cl_select_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z11cl_select_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
   " Select orders for customer 1 and follow the association to get customer name
    SELECT
      OrderId,
      CustomerId,
      Amount,
      Currency,
      \_Customer-FirstName  AS CustomerFirstName,
      \_Customer-LastName   AS CustomerLastName,
      \_Customer-City       AS CustomerCity
    FROM Z11CUST_ORDERS_R( p_customerid = '0000000001' )
    INTO TABLE @DATA(lt_orders).
    " Output results
    out->write( 'Orders for Customer 0000000001:' ).
    out->write( '---' ).
    LOOP AT lt_orders INTO DATA(ls_order).
      out->write( |Order { ls_order-OrderId }: |
              &&  |{ ls_order-Amount } { ls_order-Currency } |
              &&  |by { ls_order-CustomerFirstName } { ls_order-CustomerLastName } |
              &&  |from { ls_order-CustomerCity }| ).
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
