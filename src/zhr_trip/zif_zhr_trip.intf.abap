*"* ZHR — Travel / Trip (BUS2089) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zhr_trip PUBLIC.

  "! Wraps BAPI_TRIP_GET_DETAILS.
  METHODS trip_get_details
    IMPORTING
      !calculate_amounts TYPE BAPITRVXXX-BOOLEAN OPTIONAL
      !employeenumber TYPE BAPIEMPL-PERNR
      !get_trip_from_memory TYPE BAPITRVXXX-BOOLEAN OPTIONAL
      !iv_stats TYPE XFELD OPTIONAL
      !language TYPE BAPITRVXXX-LANGU OPTIONAL
      !periodnumber TYPE BAPITRVXXX-PERIOD OPTIONAL
      !tripnumber TYPE BAPITRIP-TRIPNO
    EXPORTING
      !framedata TYPE BAPITRMAIN
      !return TYPE BAPIRETURN
      !status TYPE BAPITRSTAO
    CHANGING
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
      !transport TYPE zif_zhr_types=>tt_bapitrvtrn
    RAISING zcx_zhr_error.

  "! Wraps BAPI_TRIP_CREATE_FROM_DATA.
  METHODS trip_create_from_data
    IMPORTING
      !batch_input_only TYPE BAPITRVXXX-BOOLEAN OPTIONAL
      !batch_session_name TYPE APQI-GROUPID OPTIONAL
      !change TYPE BAPITRVHIS OPTIONAL
      !employeenumber TYPE BAPIEMPL-PERNR
      !framedata TYPE BAPITRMAIN
      !status TYPE BAPITRVSTA OPTIONAL
    EXPORTING
      !employeenumber TYPE BAPIEMPL-PERNR
      !return TYPE BAPIRETURN
      !tripnumber TYPE BAPITRIP-TRIPNO
    CHANGING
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
      !transport TYPE zif_zhr_types=>tt_bapitrvtrn
    RAISING zcx_zhr_error.

  "! Wraps BAPI_TRIP_CHANGE_FROM_DATA.
  "! No introspection JSON yet — stub signature.
  METHODS trip_change_from_data RAISING zcx_zhr_error.

  "! Wraps BAPI_TRIP_DELETE.
  METHODS trip_delete
    IMPORTING
      !employeenumber TYPE BAPIEMPL-PERNR
      !show_dialog TYPE BAPITRVXXX-SHOW_DIALOG OPTIONAL
      !tripnumber TYPE BAPITRVXXX-TRIPNO
    EXPORTING
      !return TYPE BAPIRETURN
    RAISING zcx_zhr_error.

  "! Wraps BAPI_TRIP_APPROVE.
  METHODS trip_approve
    IMPORTING
      !employeenumber TYPE BAPIEMPL-PERNR
      !periodnumber TYPE BAPITRVXXX-PERIOD OPTIONAL
      !tripnumber TYPE BAPITRVXXX-TRIPNO
    EXPORTING
      !return TYPE BAPIRETURN
      !status_new TYPE ANTRG
    RAISING zcx_zhr_error.

ENDINTERFACE.
