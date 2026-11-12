FUNCTION z_rfc_demo_payload_build.
*" EXPORTING VALUE(ev_json) TYPE string VALUE(ev_error) TYPE string
*" TABLES it_items STRUCTURE zdem_payload_item
  CLEAR: ev_json, ev_error.
  DATA lt_items TYPE lcl_payload=>ty_items.
  LOOP AT it_items INTO DATA(ls_input).
    APPEND VALUE #( id = ls_input-id note_state = ls_input-note_state
                    note = ls_input-note ) TO lt_items.
  ENDLOOP.
  lcl_payload=>encode( EXPORTING it_items = lt_items
                       IMPORTING ev_json = ev_json ev_error = ev_error ).
ENDFUNCTION.
