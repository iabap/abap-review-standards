REPORT z_demo_expense_amount_check.

START-OF-SELECTION.
  DATA(ls_request) = VALUE zcl_demo_expense_service=>ty_request(
    company = VALUE #( ( sign = 'I' option = 'EQ' low = 'D001' ) ) ).
  DATA(ls_result) = zcl_demo_expense_service=>get_data( ls_request ).
  IF ls_result-error IS NOT INITIAL OR lines( ls_result-detail ) <> 3
     OR lines( ls_result-summary ) <> 1.
    WRITE / '校验失败：取数结果或行数不符'.
    RETURN.
  ENDIF.
  DATA(ls_total) = ls_result-summary[ 1 ].
  DATA ls_check TYPE zdem_exp_sum.
  LOOP AT ls_result-detail INTO DATA(ls_row).
    CASE ls_row-doc_no.
      WHEN '0000000101'.
        IF ls_row-fx_amt <> '720.00' OR ls_row-fx_rate <> '7.20'
           OR ls_row-rate_period <> '202601'.
          WRITE / '校验失败：101 折算金额、汇率或期间不符'.
          RETURN.
        ENDIF.
      WHEN '0000000102'.
        IF ls_row-fx_amt <> '360.00' OR ls_row-fx_rate <> '7.20'
           OR ls_row-rate_period <> '202601'.
          WRITE / '校验失败：102 折算金额、汇率或期间不符'.
          RETURN.
        ENDIF.
      WHEN '0000000103'.
        IF ls_row-fx_amt <> '-140.00' OR ls_row-fx_rate <> '7.00'
           OR ls_row-rate_period <> '202602'.
          WRITE / '校验失败：103 折算金额、汇率或期间不符'.
          RETURN.
        ENDIF.
      WHEN OTHERS.
        WRITE / '校验失败：凭证号超出示例范围'.
        RETURN.
    ENDCASE.
    ls_check-doc_amt = ls_check-doc_amt + ls_row-doc_amt.
    ls_check-local_amt = ls_check-local_amt + ls_row-local_amt.
    ls_check-group_amt = ls_check-group_amt + ls_row-group_amt.
    ls_check-fx_amt = ls_check-fx_amt + ls_row-fx_amt.
  ENDLOOP.
  IF ls_check-doc_amt <> '130.00' OR ls_check-local_amt <> '925.00'
     OR ls_check-group_amt <> '118.50' OR ls_check-fx_amt <> '940.00'
     OR ls_total-doc_amt <> ls_check-doc_amt OR ls_total-local_amt <> ls_check-local_amt
     OR ls_total-group_amt <> ls_check-group_amt OR ls_total-fx_amt <> ls_check-fx_amt
     OR ls_total-mixed_period <> abap_true OR ls_total-mixed_rate <> abap_true
     OR ls_total-fx_rate IS NOT INITIAL OR ls_total-rate_period IS NOT INITIAL.
    WRITE / '校验失败：汇总金额或混合汇率标识不符'.
    RETURN.
  ENDIF.
  WRITE / '通过：三条明细与四组金额汇总勾稽一致'.
