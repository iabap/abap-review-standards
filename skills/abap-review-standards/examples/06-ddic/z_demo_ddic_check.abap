REPORT z_demo_ddic_check.

START-OF-SELECTION.
  DATA lt_rows TYPE ztt_demo_exp_row.
  DATA ls_detail TYPE zdem_exp_row.
  DATA ls_rfc TYPE zdem_exp_rfc.
  ls_detail = VALUE #( company = 'D001' doc_no = '0000000101'
                        fisc_year = '2026' item_no = '001' doc_cur = 'USD'
                        doc_amt = '100.00' local_cur = 'CNY' local_amt = '710.00'
                        group_cur = 'EUR' group_amt = '91.00' fx_cur = 'CNY'
                        fx_amt = '720.00' ).
  APPEND ls_detail TO lt_rows.
  ls_rfc = CORRESPONDING #( ls_detail ).
  ls_rfc-doc_no = |{ ls_detail-doc_no ALPHA = OUT }|.
  IF lines( lt_rows ) = 1 AND ls_rfc-doc_no = '101'
     AND ls_rfc-local_amt = ls_detail-local_amt AND ls_rfc-local_cur = ls_detail-local_cur.
    WRITE / '通过：DDIC 行结构、表类型及 RFC 映射一致'.
  ELSE.
    WRITE / '失败：请核对行结构、表类型及 RFC 字段映射'.
  ENDIF.
