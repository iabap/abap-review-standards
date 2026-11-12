"移植片段。将 APPLY 接到实际 ALV PF-STATUS，并在调用方检查 cv_ok。
FORM validate_alv_action USING iv_scene TYPE char10
                         CHANGING cv_ok TYPE abap_bool.
  cv_ok = abap_false.
  IF iv_scene <> 'DEMO'.
    MESSAGE '请输入已配置的示例场景 DEMO' TYPE 'S' DISPLAY LIKE 'E'.
    RETURN.
  ENDIF.
  cv_ok = abap_true.
ENDFORM.

FORM handle_demo_command USING iv_command TYPE sy-ucomm
                               cs_selfield TYPE slis_selfield.
  CHECK iv_command = 'APPLY'.
  DATA lv_ok TYPE abap_bool.
  PERFORM validate_alv_action USING gv_scene CHANGING lv_ok.
  CHECK lv_ok = abap_true.
  MESSAGE '校验通过，可以继续执行当前操作' TYPE 'S'.
  cs_selfield-refresh = abap_true.
ENDFORM.
