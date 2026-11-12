FUNCTION z_demo_payload_read.
*" IMPORTING VALUE(iv_id) TYPE string
*" EXPORTING VALUE(ev_id) TYPE string VALUE(ev_error) TYPE string
  CLEAR: ev_id, ev_error.
  IF iv_id IS INITIAL OR strlen( iv_id ) > 40.
    ev_error = '请输入不超过四十字符的外部编号'.
    RETURN.
  ENDIF.
  "外部约定的编号有业务前导零，原样保留。
  ev_id = iv_id.
ENDFUNCTION.
