REPORT zr_demo_expense.

DATA gv_company TYPE zdem_exp_row-company.
DATA gs_result TYPE zcl_demo_expense_service=>ty_result.
DATA gt_detail TYPE zcl_demo_expense_service=>ty_detail.
DATA gt_document TYPE zcl_demo_expense_service=>ty_detail.
DATA gt_fcat TYPE lvc_t_fcat.
DATA gs_layout TYPE lvc_s_layo.
SELECT-OPTIONS s_buk FOR gv_company DEFAULT 'D001'.
PARAMETERS p_head TYPE abap_bool NO-DISPLAY.
PARAMETERS p_mem TYPE char64 NO-DISPLAY.

AT SELECTION-SCREEN.
  IF p_head = abap_false AND s_buk[] IS INITIAL.
    MESSAGE '请输入公司代码' TYPE 'E'.
  ENDIF.

START-OF-SELECTION.
  IF p_head = abap_true AND ( p_mem IS INITIAL OR p_mem NP 'ZDEMO_EXP_*' ).
    RETURN.
  ENDIF.
  gs_result = zcl_demo_expense_service=>get_data(
    VALUE #( company = s_buk[] ) ).
  IF p_head = abap_true.
    EXPORT result = gs_result TO MEMORY ID p_mem.
    RETURN.
  ENDIF.
  IF gs_result-error IS NOT INITIAL.
    MESSAGE gs_result-error TYPE 'S' DISPLAY LIKE 'E'.
    RETURN.
  ENDIF.
  IF gs_result-summary IS INITIAL.
    MESSAGE '所选范围没有费用明细' TYPE 'S'.
    RETURN.
  ENDIF.
  PERFORM show_summary.

FORM add_column USING iv_name TYPE c iv_long TYPE c
                      iv_medium TYPE c iv_short TYPE c
                      iv_currency TYPE c iv_hot TYPE abap_bool.
  APPEND VALUE #( fieldname = iv_name coltext = iv_long reptext = iv_long
                  scrtext_l = iv_long scrtext_m = iv_medium scrtext_s = iv_short
                  seltext = iv_long tooltip = iv_long cfieldname = iv_currency
                  hotspot = iv_hot ) TO gt_fcat.
ENDFORM.

FORM build_catalog USING iv_detail TYPE abap_bool.
  CLEAR gt_fcat.
  IF iv_detail = abap_true.
    PERFORM add_column USING 'DOC_NO' '会计凭证号' '凭证号' '凭证' space abap_true.
    PERFORM add_column USING 'FISC_YEAR' '会计年度' '会计年度' '年度' space abap_false.
    PERFORM add_column USING 'ITEM_NO' '凭证行项目' '行项目' '行项' space abap_false.
  ENDIF.
  PERFORM add_column USING 'COMPANY' '公司代码' '公司代码' '公司' space abap_false.
  PERFORM add_column USING 'DOC_CUR' '凭证货币' '凭证币种' '凭证币' space abap_false.
  PERFORM add_column USING 'DOC_AMT' '凭证货币金额' '凭证金额' '凭证额' 'DOC_CUR' abap_false.
  PERFORM add_column USING 'LOCAL_CUR' '公司代码本位币' '本位币' '本位币' space abap_false.
  PERFORM add_column USING 'LOCAL_AMT' '本位币金额' '本位币金额' '本位额' 'LOCAL_CUR' abap_false.
  PERFORM add_column USING 'GROUP_CUR' '集团货币' '集团币种' '集团币' space abap_false.
  PERFORM add_column USING 'GROUP_AMT' '集团货币金额' '集团币金额' '集团额' 'GROUP_CUR' abap_false.
  PERFORM add_column USING 'FX_CUR' '折算目标币种' '目标币种' '目标币' space abap_false.
  PERFORM add_column USING 'FX_AMT' '折算人民币金额' '折算金额' '折算额' 'FX_CUR' abap_false.
  PERFORM add_column USING 'RATE_PERIOD' '汇率期间' '汇率期间' '期间' space abap_false.
  PERFORM add_column USING 'FX_RATE' '汇率（目标币每单位原币）' '汇率' '汇率' space abap_false.
  IF iv_detail = abap_false.
    PERFORM add_column USING 'RATE_NOTE' '汇率与期间说明' '汇率说明' '说明' space abap_false.
    LOOP AT gt_fcat ASSIGNING FIELD-SYMBOL(<column>) WHERE fieldname = 'FX_RATE'.
      <column>-no_zero = abap_true.
    ENDLOOP.
  ENDIF.
  LOOP AT gt_fcat ASSIGNING FIELD-SYMBOL(<field>).
    <field>-ref_table = COND #( WHEN iv_detail = abap_true
                                 THEN 'ZDEM_EXP_ROW' ELSE 'ZDEM_EXP_SUM' ).
    <field>-ref_field = <field>-fieldname.
  ENDLOOP.
ENDFORM.

FORM show_summary.
  PERFORM build_catalog USING abap_false.
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY_LVC'
    EXPORTING i_callback_program = sy-repid
              i_callback_user_command = 'ON_SUMMARY'
              i_grid_title = '费用汇总（ZR_DEMO_EXPENSE）'
              is_layout_lvc = gs_layout
              it_fieldcat_lvc = gt_fcat
    TABLES t_outtab = gs_result-summary.
ENDFORM.

FORM on_summary USING iv_command TYPE sy-ucomm is_pick TYPE slis_selfield.
  CHECK iv_command = '&IC1' AND is_pick-tabindex > 0.
  READ TABLE gs_result-summary INDEX is_pick-tabindex INTO DATA(ls_key).
  CHECK sy-subrc = 0 AND ls_key-company IS NOT INITIAL.
  CLEAR gt_detail.
  LOOP AT gs_result-detail INTO DATA(ls_row)
    WHERE company = ls_key-company AND doc_cur = ls_key-doc_cur
      AND local_cur = ls_key-local_cur AND group_cur = ls_key-group_cur
      AND fx_cur = ls_key-fx_cur.
    APPEND ls_row TO gt_detail.
  ENDLOOP.
  IF gt_detail IS INITIAL.
    MESSAGE '所选汇总没有组成明细' TYPE 'S' DISPLAY LIKE 'E'.
    RETURN.
  ENDIF.
  PERFORM build_catalog USING abap_true.
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY_LVC'
    EXPORTING i_callback_program = sy-repid
              i_callback_user_command = 'ON_DETAIL'
              i_grid_title = '费用明细（ZR_DEMO_EXPENSE）'
              it_fieldcat_lvc = gt_fcat
    TABLES t_outtab = gt_detail.
ENDFORM.

FORM on_detail USING iv_command TYPE sy-ucomm is_pick TYPE slis_selfield.
  CHECK iv_command = '&IC1' AND is_pick-fieldname = 'DOC_NO' AND is_pick-tabindex > 0.
  READ TABLE gt_detail INDEX is_pick-tabindex INTO DATA(ls_key).
  CHECK sy-subrc = 0 AND ls_key-doc_no IS NOT INITIAL.
  "用完整凭证抬头键打开虚构凭证显示。生产入口在目标验证后替换此 FORM。
  CLEAR gt_document.
  LOOP AT gs_result-detail INTO DATA(ls_row)
    WHERE company = ls_key-company AND doc_no = ls_key-doc_no
      AND fisc_year = ls_key-fisc_year.
    APPEND ls_row TO gt_document.
  ENDLOOP.
  IF gt_document IS INITIAL.
    MESSAGE '未找到凭证' TYPE 'S' DISPLAY LIKE 'E'.
    RETURN.
  ENDIF.
  PERFORM build_catalog USING abap_true.
  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY_LVC'
    EXPORTING i_grid_title = '示例凭证显示（ZR_DEMO_EXPENSE）'
              it_fieldcat_lvc = gt_fcat
    TABLES t_outtab = gt_document.
ENDFORM.
