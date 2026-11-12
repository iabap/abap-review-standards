"移植片段：将案例 04 已同步、筛选并复核的业务键传给此 FORM。
TYPES ty_demo_selected_ids TYPE SORTED TABLE OF zdem_batch_id
  WITH UNIQUE KEY table_line.

FORM restrict_ready_rows USING it_selected TYPE ty_demo_selected_ids
                         CHANGING ct_rows TYPE zcl_demo_batch_import=>ty_results
                                  cv_count TYPE i.
  CLEAR cv_count.
  LOOP AT ct_rows ASSIGNING FIELD-SYMBOL(<row>) WHERE status = 'READY'.
    IF line_exists( it_selected[ table_line = <row>-ext_id ] ).
      cv_count = cv_count + 1.
    ELSE.
      <row>-status = 'SKIPPED'.
      <row>-message = '本次未选择该行'.
    ENDIF.
  ENDLOOP.
ENDFORM.

"使用方式：复制预览结果后调用 FORM；CV_COUNT 为零时结束当前操作。
"其余流程沿用上传 REPORT 的 INSERT_READY、提交／回滚和逐行结果刷新。
