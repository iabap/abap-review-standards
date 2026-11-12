CLASS lcl_payload IMPLEMENTATION.
  METHOD encode.
    CLEAR: ev_json, ev_error.
    LOOP AT it_items INTO DATA(ls_item).
      IF ls_item-id IS INITIAL OR ls_item-note_state NA 'VNM'.
        ev_error = |第 { sy-tabix } 行缺少编号或备注状态无效|.
        RETURN.
      ENDIF.
      IF ls_item-note_state <> 'V' AND ls_item-note IS NOT INITIAL.
        ev_error = |第 { sy-tabix } 行备注状态与值冲突|.
        RETURN.
      ENDIF.
    ENDLOOP.

    TRY.
        DATA(lo_json) = cl_sxml_string_writer=>create( type = if_sxml=>co_xt_json ).
        DATA lo_writer TYPE REF TO if_sxml_writer.
        lo_writer = lo_json.
        lo_writer->open_element( name = 'array' ).
        LOOP AT it_items INTO ls_item.
          lo_writer->open_element( name = 'object' ).
          lo_writer->open_element( name = 'str' ).
          lo_writer->write_attribute( name = 'name' value = 'id' ).
          lo_writer->write_value( value = ls_item-id ).
          lo_writer->close_element( ).

          CASE ls_item-note_state.
            WHEN 'V'.
              lo_writer->open_element( name = 'str' ).
              lo_writer->write_attribute( name = 'name' value = 'note' ).
              IF ls_item-note IS NOT INITIAL.
                lo_writer->write_value( value = ls_item-note ).
              ENDIF.
              lo_writer->close_element( ).
            WHEN 'N'.
              lo_writer->open_element( name = 'null' ).
              lo_writer->write_attribute( name = 'name' value = 'note' ).
              lo_writer->close_element( ).
          ENDCASE.
          lo_writer->close_element( ).
        ENDLOOP.
        lo_writer->close_element( ).
        ev_json = cl_abap_codepage=>convert_from( source = lo_json->get_output( ) ).
      CATCH cx_root INTO DATA(lx_error).
        CLEAR ev_json.
        ev_error = |序列化失败：{ lx_error->get_text( ) }|.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
