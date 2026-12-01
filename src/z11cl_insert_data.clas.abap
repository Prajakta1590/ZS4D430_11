CLASS z11cl_insert_data DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS z11cl_insert_data IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
   " --- Delete old data first (for re-runs) ---
    DELETE FROM z11customers.
    DELETE FROM z11cust_orders.
    " --- Insert Customers ---
 INSERT z11customers FROM TABLE @( VALUE #(
      ( client = sy-mandt customerid = '0000000001'
        first_name = 'Max'       last_name = 'Müller'
        city = 'Berlin'          street = 'Hauptstr. 1'
        postcode = '10115' )
      ( client = sy-mandt customerid = '0000000002'
        first_name = 'Anna'      last_name = 'Schmidt'
        city = 'München'         street = 'Bahnhofstr. 5'
        postcode = '80331' )
      ( client = sy-mandt customerid = '0000000003'
        first_name = 'Peter'     last_name = 'Weber'
        city = 'Hamburg'         street = 'Alsterweg 12'
        postcode = '20095' )
      ( client = sy-mandt customerid = '0000000004'
        first_name = 'Laura'     last_name = 'Schneider'
        city = 'Köln'            street = 'Domplatz 3'
        postcode = '50667' )
      ( client = sy-mandt customerid = '0000000005'
        first_name = 'Michael'   last_name = 'Fischer'
        city = 'Frankfurt'       street = 'Zeil 24'
        postcode = '60313' )
      ( client = sy-mandt customerid = '0000000006'
        first_name = 'Julia'     last_name = 'Wagner'
        city = 'Stuttgart'       street = 'Königstr. 8'
        postcode = '70173' )
      ( client = sy-mandt customerid = '0000000007'
        first_name = 'Stefan'    last_name = 'Becker'
        city = 'Düsseldorf'      street = 'Königsallee 45'
        postcode = '40212' )
      ( client = sy-mandt customerid = '0000000008'
        first_name = 'Sarah'     last_name = 'Hoffmann'
        city = 'Leipzig'         street = 'Markt 10'
        postcode = '04109' )
      ( client = sy-mandt customerid = '0000000009'
        first_name = 'Thomas'    last_name = 'Koch'
        city = 'Dresden'         street = 'Prager Str. 15'
        postcode = '01069' )
      ( client = sy-mandt customerid = '0000000010'
        first_name = 'Elena'     last_name = 'Bauer'
        city = 'Nürnberg'        street = 'Kaiserstr. 7'
        postcode = '90403' )
    ) ).


    out->write( |Customers inserted: { sy-dbcnt }| ).
    " --- Insert Orders ---
     INSERT z11cust_orders FROM TABLE @( VALUE #(
      " Orders for Customer 0000000001 (Berlin)
      ( client = sy-mandt orderid = '0000000001'
        customerid = '0000000001' amount = '150.00' currency = 'EUR' )
      ( client = sy-mandt orderid = '0000000002'
        customerid = '0000000001' amount = '230.50' currency = 'EUR' )
      " Orders for Customer 0000000002 (München)
      ( client = sy-mandt orderid = '0000000003'
        customerid = '0000000002' amount = '99.99'  currency = 'EUR' )
      ( client = sy-mandt orderid = '0000000004'
        customerid = '0000000002' amount = '450.00' currency = 'USD' )
      " Order for Customer 0000000003 (Hamburg)
      ( client = sy-mandt orderid = '0000000005'
        customerid = '0000000003' amount = '75.00'  currency = 'EUR' )
      " Orders for Customer 0000000004 (Köln)
      ( client = sy-mandt orderid = '0000000006'
        customerid = '0000000004' amount = '1250.00' currency = 'EUR' )
      ( client = sy-mandt orderid = '0000000007'
        customerid = '0000000004' amount = '340.25'  currency = 'EUR' )
      " Orders for Customer 0000000005 (Frankfurt)
      ( client = sy-mandt orderid = '0000000008'
        customerid = '0000000005' amount = '520.00' currency = 'USD' )
      " Orders for Customer 0000000006 (Stuttgart)
      ( client = sy-mandt orderid = '0000000009'
        customerid = '0000000006' amount = '89.50'  currency = 'EUR' )
      ( client = sy-mandt orderid = '0000000010'
        customerid = '0000000006' amount = '19.90'  currency = 'EUR' )

    ) ).

    out->write( |Orders inserted: { sy-dbcnt }| ).
  ENDMETHOD.
ENDCLASS.
