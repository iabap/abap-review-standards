CLASS zcl_demo_batch_import DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES: BEGIN OF ty_result,
             line_no TYPE i,
             ext_id TYPE zdem_batch_id,
             amount_cent TYPE zdem_batch_cent,
             status TYPE char12,
             message TYPE string,
           END OF ty_result,
           ty_results TYPE STANDARD TABLE OF ty_result WITH EMPTY KEY.
    CLASS-METHODS validate IMPORTING it_lines TYPE string_table
                            RETURNING VALUE(rt_result) TYPE ty_results.
    CLASS-METHODS insert_ready CHANGING ct_result TYPE ty_results
                                        cv_db_error TYPE string.
ENDCLASS.

CLASS zcl_demo_batch_import IMPLEMENTATION.
  METHOD validate.
    DATA lt_seen TYPE HASHED TABLE OF zdem_batch_id WITH UNIQUE KEY table_line.
    DATA(lv_tab) = cl_abap_char_utilities=>horizontal_tab.
    LOOP AT it_lines INTO DATA(lv_line).
      DATA(ls_result) = VALUE ty_result( line_no = sy-tabix status = 'INVALID' ).
      SPLIT lv_line AT lv_tab INTO TABLE DATA(lt_parts).
      IF lines( lt_parts ) <> 2.
        ls_result-message = '每行必须恰好包含编号和分金额两列'.
      ELSE.
        DATA(lv_id) = lt_parts[ 1 ].
        DATA(lv_amount) = lt_parts[ 2 ].
        FIND REGEX '^[A-Z0-9]{1,20}$' IN lv_id.
        IF sy-subrc <> 0.
          ls_result-message = '编号应为一至二十位大写字母或数字'.
        ELSE.
          ls_result-ext_id = lv_id.
          FIND REGEX '^-?[0-9]{1,9}$' IN lv_amount.
          IF sy-subrc <> 0.
            ls_result-message = '分金额应为最多九位数字的有符号整数'.
          ELSE.
            INSERT ls_result-ext_id INTO TABLE lt_seen.
            IF sy-subrc = 0.
              ls_result-amount_cent = CONV zdem_batch_cent( lv_amount ).
              ls_result-status = 'READY'.
              ls_result-message = '已校验，等待执行'.
            ELSE.
              ls_result-message = '文件内编号重复，仅首条有效记录进入执行'.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
      APPEND ls_result TO rt_result.
    ENDLOOP.
  ENDMETHOD.

  METHOD insert_ready.
    CLEAR cv_db_error.
    TRY.
        LOOP AT ct_result ASSIGNING FIELD-SYMBOL(<row>) WHERE status = 'READY'.
          DATA(ls_db) = VALUE zdem_batch_log(
            mandt = sy-mandt ext_id = <row>-ext_id amount_cent = <row>-amount_cent ).
          INSERT zdem_batch_log FROM @ls_db.
          IF sy-subrc = 0.
            <row>-status = 'PENDING'.
            <row>-message = '已写入，等待提交'.
          ELSEIF sy-subrc = 4.
            <row>-status = 'DUPLICATE'.
            <row>-message = '编号已存在，未覆盖'.
          ELSE.
            cv_db_error = |写入失败，返回码 { sy-subrc }|.
            RETURN.
          ENDIF.
        ENDLOOP.
      CATCH cx_sy_open_sql_db INTO DATA(lx_db).
        cv_db_error = lx_db->get_text( ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
