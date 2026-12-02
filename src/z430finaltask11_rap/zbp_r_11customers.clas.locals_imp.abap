CLASS lhc_customer DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR Customer RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Customer RESULT result.
ENDCLASS.

CLASS lhc_customer IMPLEMENTATION.
  METHOD get_global_authorizations.
    IF requested_authorizations-%create = if_abap_behv=>mk-on.
         AUTHORITY-CHECK OBJECT 'Z11AO_POST'
        ID 'Z11POSTCD' DUMMY
        ID 'ACTVT'     FIELD '01'.
      result-%create = COND #( WHEN sy-subrc = 0
                               THEN if_abap_behv=>auth-allowed
                               ELSE if_abap_behv=>auth-unauthorized ).

    ENDIF.
    IF requested_authorizations-%update = if_abap_behv=>mk-on.
    AUTHORITY-CHECK OBJECT 'Z11AO_POST'
        ID 'Z11POSTCD' DUMMY
        ID 'ACTVT'     FIELD '02'.
      result-%update = COND #( WHEN sy-subrc = 0
                               THEN if_abap_behv=>auth-allowed
                               ELSE if_abap_behv=>auth-unauthorized ).
    ENDIF.
    IF requested_authorizations-%delete = if_abap_behv=>mk-on.
    AUTHORITY-CHECK OBJECT 'Z11AO_POST'
        ID 'Z11POSTCD' DUMMY
        ID 'ACTVT'     FIELD '06'.
      result-%delete =  COND #( WHEN sy-subrc = 0
                               THEN if_abap_behv=>auth-allowed
                               ELSE if_abap_behv=>auth-unauthorized ).
    ENDIF.
    IF requested_authorizations-%action-Edit = if_abap_behv=>mk-on.
      result-%action-Edit = if_abap_behv=>auth-allowed.
    ENDIF.
  ENDMETHOD.

  METHOD get_instance_authorizations.
    READ ENTITIES OF zr_11customers IN LOCAL MODE
      ENTITY Customer
        FIELDS ( Postcode ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_customers).
    LOOP AT lt_customers INTO DATA(ls_cust).
      AUTHORITY-CHECK OBJECT 'Z11AO_POST'
        ID 'Z11POSTCD' FIELD ls_cust-Postcode
        ID 'ACTVT'     FIELD '02'.
      DATA(lv_upd) = COND #( WHEN sy-subrc = 0
                             THEN if_abap_behv=>auth-allowed
                             ELSE if_abap_behv=>auth-unauthorized ).
      AUTHORITY-CHECK OBJECT 'Z11AO_POST'
        ID 'Z11POSTCD' FIELD ls_cust-Postcode
        ID 'ACTVT'     FIELD '06'.
      DATA(lv_del) = COND #( WHEN sy-subrc = 0
                             THEN if_abap_behv=>auth-allowed
                             ELSE if_abap_behv=>auth-unauthorized ).
      APPEND VALUE #( %tky         = ls_cust-%tky
                      %update      = lv_upd
                      %action-Edit = lv_upd
                      %delete      = lv_del ) TO result.
    ENDLOOP.

  ENDMETHOD.
ENDCLASS.


CLASS lhc_order DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR Order RESULT result.

    METHODS validateAmount FOR VALIDATE ON SAVE
      IMPORTING keys FOR Order~validateAmount.

    METHODS setDefaultCurrency FOR DETERMINE ON MODIFY
      IMPORTING keys FOR Order~setDefaultCurrency.

    METHODS applyDiscount FOR MODIFY
      IMPORTING keys FOR ACTION Order~applyDiscount RESULT result.
     METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
   IMPORTING REQUEST requested_authorizations FOR Order RESULT result.

 METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
   IMPORTING keys REQUEST requested_authorizations FOR Order RESULT result.
ENDCLASS.

CLASS lhc_order IMPLEMENTATION.

  METHOD get_instance_features.
    " Disable 'Apply 10% Discount' button if Amount is already <= 0
    READ ENTITIES OF zr_11customers IN LOCAL MODE
      ENTITY Order
        FIELDS ( Amount ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_orders).

    result = VALUE #( FOR ls_order IN lt_orders
                      ( %tky = ls_order-%tky
                        %action-applyDiscount = COND #( WHEN ls_order-Amount > 0
                                                        THEN if_abap_behv=>fc-o-enabled
                                                        ELSE if_abap_behv=>fc-o-disabled ) ) ).
  ENDMETHOD.

  METHOD setDefaultCurrency.
    " Automatically set Currency = 'EUR' if blank during order creation
    READ ENTITIES OF zr_11customers IN LOCAL MODE
      ENTITY Order
        FIELDS ( Currency ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_orders).

    DELETE lt_orders WHERE Currency IS NOT INITIAL.
    IF lt_orders IS INITIAL.
      RETURN.
    ENDIF.

    MODIFY ENTITIES OF zr_11customers IN LOCAL MODE
      ENTITY Order
        UPDATE FIELDS ( Currency )
        WITH VALUE #( FOR ls_order IN lt_orders
                      ( %tky     = ls_order-%tky
                        Currency = 'EUR' ) ).
  ENDMETHOD.

  METHOD validateAmount.
    " Ensure every order amount is strictly positive
    READ ENTITIES OF zr_11customers IN LOCAL MODE
      ENTITY Order
        FIELDS ( Amount ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_orders).

    LOOP AT lt_orders INTO DATA(ls_order) WHERE Amount <= 0.
      APPEND VALUE #( %tky = ls_order-%tky ) TO failed-order.
      APPEND VALUE #(
        %tky        = ls_order-%tky
        %msg        = new_message_with_text(
                        severity = if_abap_behv_message=>severity-error
                        text     = 'Order amount must be greater than 0.' )
        %element-Amount = if_abap_behv=>mk-on
      ) TO reported-order.
    ENDLOOP.
  ENDMETHOD.

  METHOD applyDiscount.
    " Apply a 10% discount to the selected order(s)
    READ ENTITIES OF zr_11customers IN LOCAL MODE
      ENTITY Order
        FIELDS ( Amount ) WITH CORRESPONDING #( keys )
      RESULT DATA(lt_orders).

    MODIFY ENTITIES OF zr_11customers IN LOCAL MODE
      ENTITY Order
        UPDATE FIELDS ( Amount )
        WITH VALUE #( FOR ls_order IN lt_orders
                      ( %tky   = ls_order-%tky
                        Amount = ls_order-Amount * '0.90' ) ).

    " Return updated records back to UI
    READ ENTITIES OF zr_11customers IN LOCAL MODE
      ENTITY Order
        ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_updated_orders).

    result = VALUE #( FOR ls_upd IN lt_updated_orders
                      ( %tky   = ls_upd-%tky
                        %param = ls_upd ) ).
  ENDMETHOD.

    METHOD get_global_authorizations.

    IF requested_authorizations-%action-applyDiscount = if_abap_behv=>mk-on.
      result-%action-applyDiscount = if_abap_behv=>auth-allowed.
    ENDIF.
  ENDMETHOD.

  METHOD get_instance_authorizations.
    result = VALUE #( FOR key IN keys
                      ( %tky                  = key-%tky

                        %action-applyDiscount = if_abap_behv=>auth-allowed ) ).
  ENDMETHOD.

ENDCLASS.
