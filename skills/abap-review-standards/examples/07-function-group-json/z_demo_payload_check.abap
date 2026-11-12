REPORT z_demo_payload_check.
DATA lt_items TYPE STANDARD TABLE OF zdem_payload_item WITH EMPTY KEY.
DATA lv_id TYPE string.
DATA lv_json TYPE string.
DATA lv_error TYPE string.

START-OF-SELECTION.
  CALL FUNCTION 'Z_DEMO_PAYLOAD_READ'
    EXPORTING iv_id = '0007'
    IMPORTING ev_id = lv_id ev_error = lv_error.
  IF lv_id <> '0007' OR lv_error IS NOT INITIAL.
    WRITE / '普通函数模块未保留外部编号'.
    RETURN.
  ENDIF.

  lt_items = VALUE #( ( id = '0007' note_state = 'V' )
                       ( id = '0008' note_state = 'N' )
                       ( id = '0009' note_state = 'M' ) ).
  CALL FUNCTION 'Z_RFC_DEMO_PAYLOAD_BUILD'
    IMPORTING ev_json = lv_json ev_error = lv_error
    TABLES it_items = lt_items.
  DATA(lv_expected) = lv_json.
  IF lv_error IS NOT INITIAL OR lv_json IS INITIAL.
    WRITE / '首次序列化失败'.
    RETURN.
  ENDIF.
  lt_items[ 2 ]-note = '不允许为 null 同时指定文本'.
  CALL FUNCTION 'Z_RFC_DEMO_PAYLOAD_BUILD'
    IMPORTING ev_json = lv_json ev_error = lv_error
    TABLES it_items = lt_items.
  IF lv_error IS INITIAL OR lv_json IS NOT INITIAL.
    WRITE / '错误请求未清理输出'.
    RETURN.
  ENDIF.
  CLEAR lt_items[ 2 ]-note.
  CALL FUNCTION 'Z_RFC_DEMO_PAYLOAD_BUILD'
    IMPORTING ev_json = lv_json ev_error = lv_error
    TABLES it_items = lt_items.
  IF lv_error IS NOT INITIAL OR lv_json <> lv_expected.
    WRITE / '失败后重试结果不一致'.
    RETURN.
  ENDIF.
  WRITE / lv_json.
