PROGRAM sapmz_demo_scene.
DATA: gv_scene TYPE char10,
      gv_note TYPE char40,
      gv_ok TYPE sy-ucomm.

MODULE status_0100 OUTPUT.
  SET PF-STATUS 'MAIN'.
ENDMODULE.

MODULE leave_0100 INPUT.
  LEAVE TO SCREEN 0.
ENDMODULE.

MODULE validate_scene INPUT.
  IF gv_ok = 'APPLY' AND gv_scene <> 'DEMO'.
    MESSAGE '请输入已配置的示例场景 DEMO' TYPE 'E'.
  ENDIF.
ENDMODULE.

MODULE user_command_0100 INPUT.
  DATA(lv_command) = gv_ok.
  CLEAR gv_ok.
  IF lv_command = 'APPLY'.
    MESSAGE '校验通过，输入已保留' TYPE 'S'.
  ENDIF.
ENDMODULE.
