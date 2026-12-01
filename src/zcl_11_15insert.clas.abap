CLASS zcl_11_15insert DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS zcl_11_15insert IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    " 1. Optional: Clear existing records before inserting
    DELETE FROM z11depment.

    " 2. Prepare sample department records
    DATA lt_depment TYPE TABLE OF z11depment.

    lt_depment = VALUE #(
      ( id           = 'IT01'
        description  = 'Information Technology'
        head_id      = '00000001'       " Must exist in z11employ if foreign key is validated
        assistant_id = '00000002'
      )
      ( id           = 'HR01'
        description  = 'Human Resources'
        head_id      = '00000003'
        assistant_id = '00000004'
      )
      ( id           = 'FIN1'
        description  = 'Finance & Controlling'
        head_id      = '00000005'
        assistant_id = '00000006'
      )
      ( id           = 'SAL1'
        description  = 'Sales & Marketing'
        head_id      = '00000007'
        assistant_id = '00000008'
      )
    ).

    " 3. If your include structure /lrn/s_admin has audit fields (e.g., created_by, created_at)
    GET TIME STAMP FIELD DATA(lv_timestamp).
    LOOP AT lt_depment ASSIGNING FIELD-SYMBOL(<fs_dep>).
      " Populate administrative include fields if required by your exercise:
      <fs_dep>-created_by      = sy-uname.
      <fs_dep>-created_at      = lv_timestamp.

      <fs_dep>-last_changed_at = lv_timestamp.
    ENDLOOP.

    " 4. Insert data into the database table
    INSERT z11depment FROM TABLE @lt_depment.

    IF sy-subrc = 0.
      out->write( |Successfully inserted { lines( lt_depment ) } records into z11depment.| ).
    ELSE.
      out->write( |Error inserting records. SY-SUBRC: { sy-subrc }| ).
    ENDIF.

  ENDMETHOD.

ENDCLASS.
