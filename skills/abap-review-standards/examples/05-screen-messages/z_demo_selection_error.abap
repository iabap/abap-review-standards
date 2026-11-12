REPORT z_demo_selection_error.
PARAMETERS p_area TYPE char10.

AT SELECTION-SCREEN ON p_area.
  IF p_area <> 'DEMO'.
    MESSAGE '请输入已配置的示例场景 DEMO' TYPE 'E'.
  ENDIF.

START-OF-SELECTION.
  WRITE / '校验通过，开始读取示例数据'.
