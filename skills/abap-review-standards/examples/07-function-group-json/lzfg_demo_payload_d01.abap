CLASS lcl_payload DEFINITION FINAL.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_item,
             id TYPE string,
             note_state TYPE char1,
             note TYPE string,
           END OF ty_item,
           ty_items TYPE STANDARD TABLE OF ty_item WITH EMPTY KEY.
    CLASS-METHODS encode
      IMPORTING it_items TYPE ty_items
      EXPORTING ev_json TYPE string ev_error TYPE string.
ENDCLASS.
