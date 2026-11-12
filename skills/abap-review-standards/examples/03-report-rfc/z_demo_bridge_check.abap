REPORT z_demo_bridge_check.
START-OF-SELECTION.
  DATA(ls_request) = VALUE zcl_demo_expense_service=>ty_request(
    company = VALUE #( ( sign = 'I' option = 'EQ' low = 'D001' ) ) ).
  DATA(ls_direct) = zcl_demo_expense_service=>get_data( ls_request ).
  DATA(ls_first) = zcl_demo_expense_bridge=>get_data( ls_request ).
  DATA(ls_invalid) = zcl_demo_expense_bridge=>get_data( VALUE #( ) ).
  DATA(ls_second) = zcl_demo_expense_bridge=>get_data( ls_request ).
  IF lines( ls_direct-detail ) <> 3 OR ls_first <> ls_direct OR ls_second <> ls_direct
     OR ls_invalid-error IS INITIAL OR ls_invalid-detail IS NOT INITIAL.
    WRITE / '校验失败：直接取数和内存桥接结果不一致'.
    RETURN.
  ENDIF.
  WRITE / '通过：直接取数、桥接和失败后重试一致'.
