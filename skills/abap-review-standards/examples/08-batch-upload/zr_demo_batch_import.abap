REPORT zr_demo_batch_import.

TABLES sscrfields.
PARAMETERS p_file TYPE rlgrap-filename LOWER CASE OBLIGATORY.
PARAMETERS p_save AS CHECKBOX.
CONSTANTS c_max_rows TYPE i VALUE 1000.
DATA gt_lines TYPE string_table.

AT SELECTION-SCREEN.
  CHECK sscrfields-ucomm = 'ONLI' AND sy-batch = abap_false.
  CLEAR gt_lines.
  DATA(lv_filename) = CONV string( p_file ).
  cl_gui_frontend_services=>gui_upload(
    EXPORTING filename = lv_filename filetype = 'ASC' codepage = '4110'
    CHANGING data_tab = gt_lines
    EXCEPTIONS OTHERS = 1 ).
  IF sy-subrc <> 0.
    MESSAGE '读取文件失败，请检查路径和 UTF-8 编码' TYPE 'E'.
  ENDIF.
  IF lines( gt_lines ) > c_max_rows OR gt_lines IS INITIAL.
    MESSAGE '文件为空或超过示例行数上限' TYPE 'E'.
  ENDIF.

START-OF-SELECTION.
  IF gt_lines IS INITIAL.
    MESSAGE '请在 SAP GUI 中从选择屏幕执行前台文件导入' TYPE 'S' DISPLAY LIKE 'E'.
    RETURN.
  ENDIF.
  DATA(lt_result) = zcl_demo_batch_import=>validate( gt_lines ).
  IF p_save = abap_true.
    DATA lv_error TYPE string.
    zcl_demo_batch_import=>insert_ready(
      CHANGING ct_result = lt_result cv_db_error = lv_error ).
    IF lv_error IS NOT INITIAL.
      ROLLBACK WORK.
      LOOP AT lt_result ASSIGNING FIELD-SYMBOL(<row>)
        WHERE status = 'PENDING' OR status = 'READY'.
        <row>-status = 'FAILED'.
        <row>-message = '数据库错误，本次未提交'.
      ENDLOOP.
      WRITE / |数据库错误：{ lv_error }|.
    ELSE.
      COMMIT WORK.
      LOOP AT lt_result ASSIGNING <row> WHERE status = 'PENDING'.
        <row>-status = 'SAVED'.
        <row>-message = '已保存'.
      ENDLOOP.
    ENDIF.
  ENDIF.

  LOOP AT lt_result INTO DATA(ls_result).
    WRITE / |{ ls_result-line_no } { ls_result-ext_id } { ls_result-status } { ls_result-message }|.
  ENDLOOP.
