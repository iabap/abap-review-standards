REPORT z_demo_delivery.
* Synthetic fixture only. Target syntax/runtime not verified.
* Fixed two-decimal USD/EUR demo, not general SAP currency handling.
TYPES: BEGIN OF ty_row,
         id TYPE c LENGTH 4,
         currency TYPE c LENGTH 3,
         amount TYPE p LENGTH 8 DECIMALS 2,
       END OF ty_row,
       ty_rows TYPE STANDARD TABLE OF ty_row WITH DEFAULT KEY.
TYPES: BEGIN OF ty_total,
         currency TYPE c LENGTH 3,
         amount TYPE p LENGTH 10 DECIMALS 2,
       END OF ty_total,
       ty_totals TYPE SORTED TABLE OF ty_total
         WITH UNIQUE KEY currency.
TYPES: BEGIN OF ty_issue,
         position TYPE i,
         id TYPE c LENGTH 4,
         reason TYPE c LENGTH 24,
       END OF ty_issue,
       ty_issues TYPE STANDARD TABLE OF ty_issue WITH DEFAULT KEY.

CLASS lcl_service DEFINITION.
  PUBLIC SECTION.
    CLASS-METHODS evaluate
      IMPORTING it_input TYPE ty_rows
      EXPORTING et_detail TYPE ty_rows
                et_total TYPE ty_totals
                et_issue TYPE ty_issues.
ENDCLASS.

CLASS lcl_service IMPLEMENTATION.
  METHOD evaluate.
    DATA: lt_seen TYPE HASHED TABLE OF ty_row WITH UNIQUE KEY id,
          ls_row TYPE ty_row,
          ls_total TYPE ty_total,
          ls_issue TYPE ty_issue,
          lv_position TYPE i.
    CLEAR: et_detail, et_total, et_issue.
    LOOP AT it_input INTO ls_row.
      lv_position = sy-tabix.
      CLEAR ls_issue.
      ls_issue-position = lv_position.
      ls_issue-id = ls_row-id.
      IF ls_row-id IS INITIAL.
        ls_issue-reason = 'MISSING_ID'.
      ELSEIF ls_row-currency <> 'USD' AND ls_row-currency <> 'EUR'.
        ls_issue-reason = 'UNSUPPORTED_CURRENCY'.
      ELSE.
        INSERT ls_row INTO TABLE lt_seen.
        IF sy-subrc <> 0.
          ls_issue-reason = 'DUPLICATE_ID'.
        ENDIF.
      ENDIF.
      IF ls_issue-reason IS NOT INITIAL.
        APPEND ls_issue TO et_issue.
        CONTINUE.
      ENDIF.
      APPEND ls_row TO et_detail.
      CLEAR ls_total.
      ls_total-currency = ls_row-currency.
      ls_total-amount = ls_row-amount.
      COLLECT ls_total INTO et_total.
    ENDLOOP.
  ENDMETHOD.
ENDCLASS.

DATA: gt_input TYPE ty_rows,
      gt_detail TYPE ty_rows,
      gt_total TYPE ty_totals,
      gt_issue TYPE ty_issues,
      gs_row TYPE ty_row,
      gs_total TYPE ty_total,
      gs_issue TYPE ty_issue.

START-OF-SELECTION.
  gs_row-id = '0001'.
  gs_row-currency = 'USD'.
  gs_row-amount = '100.00'.
  APPEND gs_row TO gt_input.
  gs_row-id = '0002'.
  gs_row-amount = '-20.00'.
  APPEND gs_row TO gt_input.
  gs_row-id = '0003'.
  gs_row-currency = 'EUR'.
  gs_row-amount = '50.00'.
  APPEND gs_row TO gt_input.
  gs_row-id = '0001'.
  gs_row-currency = 'USD'.
  gs_row-amount = '999.00'.
  APPEND gs_row TO gt_input.
  gs_row-id = '0004'.
  CLEAR gs_row-currency.
  gs_row-amount = '5.00'.
  APPEND gs_row TO gt_input.

  lcl_service=>evaluate(
    EXPORTING it_input = gt_input
    IMPORTING et_detail = gt_detail
              et_total = gt_total
              et_issue = gt_issue ).
  WRITE: / 'DETAIL: ID / CURRENCY / AMOUNT'.
  LOOP AT gt_detail INTO gs_row.
    WRITE: / gs_row-id, gs_row-currency, gs_row-amount.
  ENDLOOP.
  WRITE: / 'TOTAL: CURRENCY / AMOUNT'.
  LOOP AT gt_total INTO gs_total.
    WRITE: / gs_total-currency, gs_total-amount.
  ENDLOOP.
  WRITE: / 'ISSUES: POSITION / ID / REASON'.
  LOOP AT gt_issue INTO gs_issue.
    WRITE: / gs_issue-position, gs_issue-id, gs_issue-reason.
  ENDLOOP.
