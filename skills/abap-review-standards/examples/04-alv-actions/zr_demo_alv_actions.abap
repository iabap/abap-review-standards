REPORT zr_demo_alv_actions.

TYPES: BEGIN OF ty_row,
         row_key TYPE char10,
         description TYPE char40,
         eligible TYPE abap_bool,
         checked TYPE abap_bool,
         result TYPE char40,
       END OF ty_row.
DATA gt_rows TYPE STANDARD TABLE OF ty_row WITH EMPTY KEY.
DATA gt_catalog TYPE lvc_t_fcat.
DATA gs_layout TYPE lvc_s_layo.

START-OF-SELECTION.
  gt_rows = VALUE #(
    ( row_key = 'A01' description = '可处理行一' eligible = abap_true )
    ( row_key = 'A02' description = '不可处理行' )
    ( row_key = 'A03' description = '可处理行三' eligible = abap_true ) ).
  PERFORM column USING 'ROW_KEY' '业务编号' '业务编号' '编号' abap_false.
  PERFORM column USING 'DESCRIPTION' '业务说明' '业务说明' '说明' abap_false.
  PERFORM column USING 'ELIGIBLE' '是否可操作' '可操作' '可操作' abap_false.
  PERFORM column USING 'CHECKED' '选择此行' '选择' '选择' abap_true.
  PERFORM column USING 'RESULT' '操作结果' '操作结果' '结果' abap_false.
  gs_layout-no_totline = abap_true.
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY_LVC'
    EXPORTING i_callback_program = sy-repid
              i_callback_pf_status_set = 'SET_STATUS'
              i_callback_user_command = 'ON_ACTION'
              i_grid_title = '批量选择演示（ZR_DEMO_ALV_ACTIONS）'
              is_layout_lvc = gs_layout
              it_fieldcat_lvc = gt_catalog
    TABLES t_outtab = gt_rows.

FORM column USING iv_name TYPE c iv_long TYPE c iv_medium TYPE c
                  iv_short TYPE c iv_checkbox TYPE abap_bool.
  APPEND VALUE #( fieldname = iv_name coltext = iv_long reptext = iv_long
                  scrtext_l = iv_long scrtext_m = iv_medium scrtext_s = iv_short
                  seltext = iv_long tooltip = iv_long
                  inttype = 'C' outputlen = COND #( WHEN iv_name = 'CHECKED'
                                    OR iv_name = 'ELIGIBLE' THEN 6
                                    WHEN iv_name = 'ROW_KEY' THEN 10 ELSE 40 )
                  checkbox = iv_checkbox edit = iv_checkbox ) TO gt_catalog.
ENDFORM.

FORM set_status USING it_excluding TYPE slis_t_extab.
  SET PF-STATUS 'DEMO_ALV' EXCLUDING it_excluding.
ENDFORM.

FORM on_action USING iv_command TYPE sy-ucomm cs_pick TYPE slis_selfield.
  CHECK iv_command = 'ZALL' OR iv_command = 'ZNONE' OR iv_command = 'ZVIS'
     OR iv_command = 'ZUNVIS' OR iv_command = 'ZAPPLY'.
  DATA lo_grid TYPE REF TO cl_gui_alv_grid.
  DATA lt_hidden TYPE lvc_t_fidx.
  DATA lt_keys TYPE SORTED TABLE OF char10 WITH UNIQUE KEY table_line.
  "在目标验证全屏 Grid 取得方式和索引映射后再采用。
  CALL FUNCTION 'GET_GLOBALS_FROM_SLVC_FULLSCR'
    IMPORTING e_grid = lo_grid.
  IF lo_grid IS NOT BOUND.
    MESSAGE '无法取得当前 ALV，操作已结束' TYPE 'S' DISPLAY LIKE 'E'.
    RETURN.
  ENDIF.
  lo_grid->check_changed_data( IMPORTING e_valid = DATA(lv_valid) ).
  IF lv_valid <> abap_true.
    MESSAGE '请先修正表格中的输入' TYPE 'S' DISPLAY LIKE 'E'.
    RETURN.
  ENDIF.
  lo_grid->get_filtered_entries( IMPORTING et_filtered_entries = lt_hidden ).

  LOOP AT gt_rows ASSIGNING FIELD-SYMBOL(<row>).
    DATA(lv_index) = sy-tabix.
    IF ( iv_command = 'ZVIS' OR iv_command = 'ZUNVIS' OR iv_command = 'ZAPPLY' )
      AND line_exists( lt_hidden[ table_line = lv_index ] ).
      CONTINUE.
    ENDIF.
    CASE iv_command.
      WHEN 'ZALL' OR 'ZVIS'.
        <row>-checked = xsdbool( <row>-eligible = abap_true ).
      WHEN 'ZNONE' OR 'ZUNVIS'.
        CLEAR <row>-checked.
      WHEN 'ZAPPLY'.
        IF <row>-checked = abap_true AND <row>-eligible = abap_true.
          INSERT <row>-row_key INTO TABLE lt_keys.
        ENDIF.
    ENDCASE.
  ENDLOOP.

  IF iv_command = 'ZAPPLY'.
    IF lt_keys IS INITIAL.
      MESSAGE '请选择可见且可操作的业务行' TYPE 'S' DISPLAY LIKE 'E'.
      RETURN.
    ENDIF.
    "教学操作只写结果列。真实动作在服务中按业务键复核状态与权限。
    LOOP AT gt_rows ASSIGNING <row>.
      IF <row>-eligible = abap_true AND line_exists( lt_keys[ table_line = <row>-row_key ] ).
        <row>-result = '已模拟处理'.
        CLEAR <row>-checked.
      ENDIF.
    ENDLOOP.
    MESSAGE |已模拟处理 { lines( lt_keys ) } 行| TYPE 'S'.
  ENDIF.
  cs_pick-refresh = abap_true.
  cs_pick-row_stable = abap_true.
  cs_pick-col_stable = abap_true.
ENDFORM.
