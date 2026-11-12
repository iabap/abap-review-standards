CLASS zcl_demo_expense_bridge DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    CLASS-METHODS get_data
      IMPORTING is_request TYPE zcl_demo_expense_service=>ty_request
      RETURNING VALUE(rs_result) TYPE zcl_demo_expense_service=>ty_result.
ENDCLASS.

CLASS zcl_demo_expense_bridge IMPLEMENTATION.
  METHOD get_data.
    DATA lv_mem TYPE char64.
    DATA lt_company TYPE zcl_demo_expense_service=>ty_company_range.
    lt_company = is_request-company.
    TRY.
        lv_mem = zcl_demo_expense_service=>c_mem_prefix &&
                 cl_system_uuid=>create_uuid_c32_static( ).
      CATCH cx_uuid_error.
        rs_result-error = '无法分配本次报表调用的内存标识'.
        RETURN.
    ENDTRY.

    FREE MEMORY ID lv_mem.
    TRY.
        SUBMIT zr_demo_expense
          WITH s_buk IN lt_company WITH p_head = abap_true WITH p_mem = lv_mem
          AND RETURN.
        IMPORT result = rs_result FROM MEMORY ID lv_mem.
        IF sy-subrc <> 0.
          CLEAR rs_result.
          rs_result-error = '报表未返回本次结果'.
        ENDIF.
      CATCH cx_root INTO DATA(lx_error).
        CLEAR rs_result.
        rs_result-error = |报表取数失败：{ lx_error->get_text( ) }|.
    ENDTRY.
    FREE MEMORY ID lv_mem.
  ENDMETHOD.
ENDCLASS.
