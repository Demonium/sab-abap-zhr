*"* ZHR — Travel / Trip (BUS2089) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zhr_trip constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zhr_trip_exit PUBLIC.

  METHODS before_trip_get_details
    CHANGING
      !calculate_amounts TYPE BAPITRVXXX-BOOLEAN
      !employeenumber TYPE BAPIEMPL-PERNR
      !get_trip_from_memory TYPE BAPITRVXXX-BOOLEAN
      !iv_stats TYPE XFELD
      !language TYPE BAPITRVXXX-LANGU
      !periodnumber TYPE BAPITRVXXX-PERIOD
      !tripnumber TYPE BAPITRIP-TRIPNO
      !framedata TYPE BAPITRMAIN
      !return TYPE BAPIRETURN
      !status TYPE BAPITRSTAO
      !addinfo TYPE zif_zhr_types=>tt_bapitraddi
      !amounts TYPE zif_zhr_types=>tt_bapitrvsum
      !attachments TYPE zif_zhr_types=>tt_ptrv_bapi_attachments
      !costdist_mile TYPE zif_zhr_types=>tt_bapitrvcom
      !costdist_rece TYPE zif_zhr_types=>tt_bapitrvcor
      !costdist_stop TYPE zif_zhr_types=>tt_bapitrvcos
      !costdist_trip TYPE zif_zhr_types=>tt_bapitrvcot
      !deductions TYPE zif_zhr_types=>tt_bapitrvded
      !emp_info TYPE zif_zhr_types=>tt_bapitrvemp
      !mileage TYPE zif_zhr_types=>tt_bapitrvmil
      !receipts TYPE zif_zhr_types=>tt_bapitrvreo
      !stopover TYPE zif_zhr_types=>tt_bapitrvsto
      !text TYPE zif_zhr_types=>tt_bapitrtext
      !transport TYPE zif_zhr_types=>tt_bapitrvtrn.
  METHODS after_trip_get_details
    CHANGING
      !calculate_amounts TYPE BAPITRVXXX-BOOLEAN
      !employeenumber TYPE BAPIEMPL-PERNR
      !get_trip_from_memory TYPE BAPITRVXXX-BOOLEAN
      !iv_stats TYPE XFELD
      !language TYPE BAPITRVXXX-LANGU
      !periodnumber TYPE BAPITRVXXX-PERIOD
      !tripnumber TYPE BAPITRIP-TRIPNO
      !framedata TYPE BAPITRMAIN
      !return TYPE BAPIRETURN
      !status TYPE BAPITRSTAO
      !addinfo TYPE zif_zhr_types=>tt_bapitraddi
      !amounts TYPE zif_zhr_types=>tt_bapitrvsum
      !attachments TYPE zif_zhr_types=>tt_ptrv_bapi_attachments
      !costdist_mile TYPE zif_zhr_types=>tt_bapitrvcom
      !costdist_rece TYPE zif_zhr_types=>tt_bapitrvcor
      !costdist_stop TYPE zif_zhr_types=>tt_bapitrvcos
      !costdist_trip TYPE zif_zhr_types=>tt_bapitrvcot
      !deductions TYPE zif_zhr_types=>tt_bapitrvded
      !emp_info TYPE zif_zhr_types=>tt_bapitrvemp
      !mileage TYPE zif_zhr_types=>tt_bapitrvmil
      !receipts TYPE zif_zhr_types=>tt_bapitrvreo
      !stopover TYPE zif_zhr_types=>tt_bapitrvsto
      !text TYPE zif_zhr_types=>tt_bapitrtext
      !transport TYPE zif_zhr_types=>tt_bapitrvtrn.

  METHODS before_trip_create_from_data
    CHANGING
      !batch_input_only TYPE BAPITRVXXX-BOOLEAN
      !batch_session_name TYPE APQI-GROUPID
      !change TYPE BAPITRVHIS
      !employeenumber TYPE BAPIEMPL-PERNR
      !framedata TYPE BAPITRMAIN
      !status TYPE BAPITRVSTA
      !employeenumber TYPE BAPIEMPL-PERNR
      !return TYPE BAPIRETURN
      !tripnumber TYPE BAPITRIP-TRIPNO
      !addinfo TYPE zif_zhr_types=>tt_bapitraddi
      !advance TYPE zif_zhr_types=>tt_bapitrvsch
      !costdist_mile TYPE zif_zhr_types=>tt_bapitrvcom
      !costdist_rece TYPE zif_zhr_types=>tt_bapitrvcor
      !costdist_stop TYPE zif_zhr_types=>tt_bapitrvcos
      !costdist_trip TYPE zif_zhr_types=>tt_bapitrvcot
      !deductions TYPE zif_zhr_types=>tt_bapitrvded
      !mileage TYPE zif_zhr_types=>tt_bapitrvmil
      !receipts TYPE zif_zhr_types=>tt_bapitrvrec
      !receipts_jurcodes TYPE zif_zhr_types=>tt_bapijurcode
      !receipts_service_provider TYPE zif_zhr_types=>tt_bapirecpayot
      !stopover TYPE zif_zhr_types=>tt_bapitrvsto
      !text TYPE zif_zhr_types=>tt_bapitrtext
      !transport TYPE zif_zhr_types=>tt_bapitrvtrn.
  METHODS after_trip_create_from_data
    CHANGING
      !batch_input_only TYPE BAPITRVXXX-BOOLEAN
      !batch_session_name TYPE APQI-GROUPID
      !change TYPE BAPITRVHIS
      !employeenumber TYPE BAPIEMPL-PERNR
      !framedata TYPE BAPITRMAIN
      !status TYPE BAPITRVSTA
      !employeenumber TYPE BAPIEMPL-PERNR
      !return TYPE BAPIRETURN
      !tripnumber TYPE BAPITRIP-TRIPNO
      !addinfo TYPE zif_zhr_types=>tt_bapitraddi
      !advance TYPE zif_zhr_types=>tt_bapitrvsch
      !costdist_mile TYPE zif_zhr_types=>tt_bapitrvcom
      !costdist_rece TYPE zif_zhr_types=>tt_bapitrvcor
      !costdist_stop TYPE zif_zhr_types=>tt_bapitrvcos
      !costdist_trip TYPE zif_zhr_types=>tt_bapitrvcot
      !deductions TYPE zif_zhr_types=>tt_bapitrvded
      !mileage TYPE zif_zhr_types=>tt_bapitrvmil
      !receipts TYPE zif_zhr_types=>tt_bapitrvrec
      !receipts_jurcodes TYPE zif_zhr_types=>tt_bapijurcode
      !receipts_service_provider TYPE zif_zhr_types=>tt_bapirecpayot
      !stopover TYPE zif_zhr_types=>tt_bapitrvsto
      !text TYPE zif_zhr_types=>tt_bapitrtext
      !transport TYPE zif_zhr_types=>tt_bapitrvtrn.

  METHODS before_trip_change_from_data.
  METHODS after_trip_change_from_data.

  METHODS before_trip_delete
    CHANGING
      !employeenumber TYPE BAPIEMPL-PERNR
      !show_dialog TYPE BAPITRVXXX-SHOW_DIALOG
      !tripnumber TYPE BAPITRVXXX-TRIPNO
      !return TYPE BAPIRETURN.
  METHODS after_trip_delete
    CHANGING
      !employeenumber TYPE BAPIEMPL-PERNR
      !show_dialog TYPE BAPITRVXXX-SHOW_DIALOG
      !tripnumber TYPE BAPITRVXXX-TRIPNO
      !return TYPE BAPIRETURN.

  METHODS before_trip_approve
    CHANGING
      !employeenumber TYPE BAPIEMPL-PERNR
      !periodnumber TYPE BAPITRVXXX-PERIOD
      !tripnumber TYPE BAPITRVXXX-TRIPNO
      !return TYPE BAPIRETURN
      !status_new TYPE ANTRG.
  METHODS after_trip_approve
    CHANGING
      !employeenumber TYPE BAPIEMPL-PERNR
      !periodnumber TYPE BAPITRVXXX-PERIOD
      !tripnumber TYPE BAPITRVXXX-TRIPNO
      !return TYPE BAPIRETURN
      !status_new TYPE ANTRG.

ENDINTERFACE.
