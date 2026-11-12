CLASS zcl_demo_expense_service DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    TYPES ty_company_range TYPE RANGE OF zdem_exp_row-company.
    TYPES: BEGIN OF ty_request,
             company TYPE ty_company_range,
           END OF ty_request.
    TYPES ty_detail TYPE STANDARD TABLE OF zdem_exp_row WITH EMPTY KEY.
    TYPES ty_summary TYPE STANDARD TABLE OF zdem_exp_sum WITH EMPTY KEY.
    TYPES: BEGIN OF ty_result,
             detail TYPE ty_detail,
             summary TYPE ty_summary,
             error TYPE string,
           END OF ty_result.
    CONSTANTS c_mem_prefix TYPE string VALUE 'ZDEMO_EXP_'.
    CLASS-METHODS get_data IMPORTING is_request TYPE ty_request
                           RETURNING VALUE(rs_result) TYPE ty_result.
  PRIVATE SECTION.
    CLASS-METHODS fixtures RETURNING VALUE(rt_detail) TYPE ty_detail.
ENDCLASS.

CLASS zcl_demo_expense_service IMPLEMENTATION.
  METHOD fixtures.
    "虚构账面数据。三组账面金额与报表折算各自独立。
    rt_detail = VALUE #(
      ( company = 'D001' doc_no = '0000000101' fisc_year = '2026' item_no = '001'
        doc_cur = 'USD' doc_amt = '100.00' local_cur = 'CNY' local_amt = '710.00'
        group_cur = 'EUR' group_amt = '91.00' fx_cur = 'CNY'
        rate_period = '202601' fx_rate = '7.20' )
      ( company = 'D001' doc_no = '0000000102' fisc_year = '2026' item_no = '001'
        doc_cur = 'USD' doc_amt = '50.00' local_cur = 'CNY' local_amt = '355.00'
        group_cur = 'EUR' group_amt = '45.50' fx_cur = 'CNY'
        rate_period = '202601' fx_rate = '7.20' )
      ( company = 'D001' doc_no = '0000000103' fisc_year = '2026' item_no = '001'
        doc_cur = 'USD' doc_amt = '-20.00' local_cur = 'CNY' local_amt = '-140.00'
        group_cur = 'EUR' group_amt = '-18.00' fx_cur = 'CNY'
        rate_period = '202602' fx_rate = '7.00' ) ).
  ENDMETHOD.

  METHOD get_data.
    DATA lt_totals TYPE SORTED TABLE OF zdem_exp_sum
      WITH UNIQUE KEY company doc_cur local_cur group_cur fx_cur.

    IF is_request-company IS INITIAL.
      rs_result-error = '请输入公司代码'.
      RETURN.
    ENDIF.

    DATA(lt_source) = fixtures( ).
    LOOP AT lt_source INTO DATA(ls_detail) WHERE company IN is_request-company.
      IF ls_detail-fx_rate <= 0 OR ls_detail-rate_period IS INITIAL.
        CLEAR rs_result.
        rs_result-error = '折算汇率或期间缺失'.
        RETURN.
      ENDIF.
      "示例货币均为两位小数，汇率方向为 1 USD = x CNY。
      ls_detail-fx_amt = ls_detail-doc_amt * ls_detail-fx_rate.
      APPEND ls_detail TO rs_result-detail.

      READ TABLE lt_totals ASSIGNING FIELD-SYMBOL(<total>)
        WITH TABLE KEY company = ls_detail-company doc_cur = ls_detail-doc_cur
                       local_cur = ls_detail-local_cur group_cur = ls_detail-group_cur
                       fx_cur = ls_detail-fx_cur.
      IF sy-subrc <> 0.
        INSERT VALUE #( company = ls_detail-company doc_cur = ls_detail-doc_cur
                        local_cur = ls_detail-local_cur group_cur = ls_detail-group_cur
                        fx_cur = ls_detail-fx_cur rate_period = ls_detail-rate_period
                        fx_rate = ls_detail-fx_rate ) INTO TABLE lt_totals ASSIGNING <total>.
      ENDIF.
      <total>-doc_amt = <total>-doc_amt + ls_detail-doc_amt.
      <total>-local_amt = <total>-local_amt + ls_detail-local_amt.
      <total>-group_amt = <total>-group_amt + ls_detail-group_amt.
      <total>-fx_amt = <total>-fx_amt + ls_detail-fx_amt.
      IF <total>-rate_period <> ls_detail-rate_period.
        <total>-mixed_period = abap_true.
      ENDIF.
      IF <total>-fx_rate <> ls_detail-fx_rate.
        <total>-mixed_rate = abap_true.
      ENDIF.
    ENDLOOP.

    LOOP AT lt_totals INTO DATA(ls_total).
      IF ls_total-mixed_period = abap_true.
        ls_total-rate_note = '多期间'.
        CLEAR ls_total-rate_period.
      ENDIF.
      IF ls_total-mixed_rate = abap_true.
        ls_total-rate_note = |{ ls_total-rate_note } 多汇率|.
        CLEAR ls_total-fx_rate.
      ENDIF.
      APPEND ls_total TO rs_result-summary.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.
