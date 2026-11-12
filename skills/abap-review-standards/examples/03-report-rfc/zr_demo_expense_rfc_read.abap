FUNCTION zr_demo_expense_rfc_read.
*"  IMPORTING VALUE(iv_company) TYPE zdem_exp_company
*"            VALUE(iv_doc) TYPE string OPTIONAL
*"  EXPORTING VALUE(ev_count) TYPE i
*"            VALUE(ev_error) TYPE string
*"  TABLES    et_detail STRUCTURE zdem_exp_rfc
  DATA lv_doc TYPE zdem_exp_doc.
  DATA lv_external TYPE string.
  CLEAR: ev_count, ev_error, et_detail[].

  IF iv_company IS INITIAL.
    ev_error = '请输入公司代码'.
    RETURN.
  ENDIF.
  IF iv_doc IS NOT INITIAL.
    IF strlen( iv_doc ) > 10 OR iv_doc CN '0123456789'.
      ev_error = '凭证号应为最多十位数字'.
      RETURN.
    ENDIF.
    lv_doc = iv_doc.
    lv_doc = |{ lv_doc ALPHA = IN }|.
  ENDIF.

  DATA(ls_request) = VALUE zcl_demo_expense_service=>ty_request(
    company = VALUE #( ( sign = 'I' option = 'EQ' low = iv_company ) ) ).
  DATA(ls_result) = zcl_demo_expense_service=>get_data( ls_request ).
  ev_error = ls_result-error.
  IF ev_error IS NOT INITIAL.
    RETURN.
  ENDIF.

  LOOP AT ls_result-detail INTO DATA(ls_detail).
    IF lv_doc IS NOT INITIAL AND ls_detail-doc_no <> lv_doc.
      CONTINUE.
    ENDIF.
    DATA(ls_external) = CORRESPONDING zdem_exp_rfc( ls_detail ).
    lv_external = |{ ls_detail-doc_no ALPHA = OUT }|.
    IF lv_external IS INITIAL AND ls_detail-doc_no = '0000000000'.
      lv_external = '0'.
    ENDIF.
    ls_external-doc_no = lv_external.
    APPEND ls_external TO et_detail.
  ENDLOOP.
  ev_count = lines( et_detail[] ).
ENDFUNCTION.
