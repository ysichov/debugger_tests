*&---------------------------------------------------------------------*
*& Report ZVERTEX_DEBUG_LAB
*&---------------------------------------------------------------------*
*& VERTEX debugger demo: runs the freight price calculation for one
*& scenario and writes the returned amount and currency.
*&
*& The report is deliberately thin. The engine lives in ZCL_CALC_FACADE
*& (data provider, pricing strategy, configurable modifier pipeline).
*& Runtime values come from the ZLOG_* Customizing tables, prepared by
*& the setup report for the same scenario.
*&
*& Scenarios:
*&   CLEAN     - no defect
*&   PRECISION - fuel rate rounded before multiplication (ZCL_MOD_FUEL)
*&   STATE     - shipment Customizing marks cargo hazardous
*&               (ZCL_MOD_HAZARD)
*&   PIPELINE  - Customizing executes VAT before discount
*&   MULTI     - all three defects together
*&---------------------------------------------------------------------*
REPORT zvertex_debug_lab.

PARAMETERS p_clean RADIOBUTTON GROUP sc DEFAULT 'X'.
PARAMETERS p_prec  RADIOBUTTON GROUP sc.
PARAMETERS p_state RADIOBUTTON GROUP sc.
PARAMETERS p_pipe  RADIOBUTTON GROUP sc.
PARAMETERS p_multi RADIOBUTTON GROUP sc.

START-OF-SELECTION.

  DATA(lv_scenario) = COND char12( WHEN p_prec = abap_true THEN 'PRECISION'
                                    WHEN p_state = abap_true THEN 'STATE'
                                    WHEN p_pipe = abap_true THEN 'PIPELINE'
                                    WHEN p_multi = abap_true THEN 'MULTI'
                                    ELSE 'CLEAN' ).
  DATA(ls_result) = NEW zcl_calc_facade( )->run( iv_scenario = lv_scenario ).
  WRITE: / 'Returned result:', ls_result-amount, ls_result-currency.
