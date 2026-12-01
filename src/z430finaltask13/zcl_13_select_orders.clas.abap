CLASS zcl_13_select_orders DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_13_select_orders IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    " 1. Alte Testdaten löschen (damit das Programm mehrfach ohne Fehler läuft)
  DELETE FROM z13cust_orders.
  DELETE FROM z13customers.

  " 2. Testkunden in Z13CUSTOMERS einfügen
  DATA lt_customers TYPE TABLE OF z13customers.
  lt_customers = VALUE #(
    ( customerid = '000001' first_name = 'Max' last_name = 'Mustermann' city = 'Berlin' street = 'Hauptstr. 1' postal_code = '10115' )
    ( customerid = '000002' first_name = 'Anna' last_name = 'Schmidt' city = 'Hamburg' street = 'Elbweg 5' postal_code = '20095' )
  ).
  INSERT z13customers FROM TABLE @lt_customers.
  " 3. Testbestellungen in Z13CUST_ORDERS einfügen
  DATA lt_orders TYPE TABLE OF z13cust_orders.
  lt_orders = VALUE #(
    ( orderid = '000001' customerid = '000001' amount = '150.00' currency = 'EUR' )
    ( orderid = '000002' customerid = '000001' amount = '299.50' currency = 'EUR' )
    ( orderid = '000003' customerid = '000002' amount = '89.00' currency = 'EUR' )
  ).
  INSERT z13cust_orders FROM TABLE @lt_orders.

  " 4. Daten über die CDS-View mit Parameter & Assoziation abfragen
  SELECT FROM z13cust_orders_r( p_customerid = '000001' )
FIELDS Customerid,
Orderid,
\_customer-firstName,
\_customer-lastName,
Amount,
Currency
    INTO TABLE @DATA(result).

  out->write( result ).

  ENDMETHOD.
ENDCLASS.
