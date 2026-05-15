*"* ZHR — Travel / Trip (BUS2089) adapter. Generated (phase 2).
*"* Optional zif_zhr_trip_exit runs before/after each FM call.
CLASS zcl_zhr_trip DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zhr_trip.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zhr_trip_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zhr_trip_exit.
ENDCLASS.

CLASS zcl_zhr_trip IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zhr_trip~trip_get_details.
    DATA l_calculate_amounts TYPE BAPITRVXXX-BOOLEAN.
    DATA l_employeenumber TYPE BAPIEMPL-PERNR.
    DATA l_get_trip_from_memory TYPE BAPITRVXXX-BOOLEAN.
    DATA l_iv_stats TYPE XFELD.
    DATA l_language TYPE BAPITRVXXX-LANGU.
    DATA l_periodnumber TYPE BAPITRVXXX-PERIOD.
    DATA l_tripnumber TYPE BAPITRIP-TRIPNO.
    DATA l_framedata TYPE BAPITRMAIN.
    DATA l_return TYPE BAPIRETURN.
    DATA l_status TYPE BAPITRSTAO.
    DATA l_addinfo TYPE zif_zhr_types=>tt_bapitraddi.
    DATA l_amounts TYPE zif_zhr_types=>tt_bapitrvsum.
    DATA l_attachments TYPE zif_zhr_types=>tt_ptrv_bapi_attachments.
    DATA l_costdist_mile TYPE zif_zhr_types=>tt_bapitrvcom.
    DATA l_costdist_rece TYPE zif_zhr_types=>tt_bapitrvcor.
    DATA l_costdist_stop TYPE zif_zhr_types=>tt_bapitrvcos.
    DATA l_costdist_trip TYPE zif_zhr_types=>tt_bapitrvcot.
    DATA l_deductions TYPE zif_zhr_types=>tt_bapitrvded.
    DATA l_emp_info TYPE zif_zhr_types=>tt_bapitrvemp.
    DATA l_mileage TYPE zif_zhr_types=>tt_bapitrvmil.
    DATA l_receipts TYPE zif_zhr_types=>tt_bapitrvreo.
    DATA l_stopover TYPE zif_zhr_types=>tt_bapitrvsto.
    DATA l_text TYPE zif_zhr_types=>tt_bapitrtext.
    DATA l_transport TYPE zif_zhr_types=>tt_bapitrvtrn.
    l_calculate_amounts = calculate_amounts.
    l_employeenumber = employeenumber.
    l_get_trip_from_memory = get_trip_from_memory.
    l_iv_stats = iv_stats.
    l_language = language.
    l_periodnumber = periodnumber.
    l_tripnumber = tripnumber.
    l_addinfo = addinfo.
    l_amounts = amounts.
    l_attachments = attachments.
    l_costdist_mile = costdist_mile.
    l_costdist_rece = costdist_rece.
    l_costdist_stop = costdist_stop.
    l_costdist_trip = costdist_trip.
    l_deductions = deductions.
    l_emp_info = emp_info.
    l_mileage = mileage.
    l_receipts = receipts.
    l_stopover = stopover.
    l_text = text.
    l_transport = transport.

    IF mo_exit IS BOUND.
      mo_exit->before_trip_get_details( CHANGING
        calculate_amounts = l_calculate_amounts
        employeenumber = l_employeenumber
        get_trip_from_memory = l_get_trip_from_memory
        iv_stats = l_iv_stats
        language = l_language
        periodnumber = l_periodnumber
        tripnumber = l_tripnumber
        framedata = l_framedata
        return = l_return
        status = l_status
        addinfo = l_addinfo
        amounts = l_amounts
        attachments = l_attachments
        costdist_mile = l_costdist_mile
        costdist_rece = l_costdist_rece
        costdist_stop = l_costdist_stop
        costdist_trip = l_costdist_trip
        deductions = l_deductions
        emp_info = l_emp_info
        mileage = l_mileage
        receipts = l_receipts
        stopover = l_stopover
        text = l_text
        transport = l_transport ).
    ENDIF.

    CALL FUNCTION 'BAPI_TRIP_GET_DETAILS'
      EXPORTING
        CALCULATE_AMOUNTS    = l_calculate_amounts
        EMPLOYEENUMBER       = l_employeenumber
        GET_TRIP_FROM_MEMORY = l_get_trip_from_memory
        IV_STATS             = l_iv_stats
        LANGUAGE             = l_language
        PERIODNUMBER         = l_periodnumber
        TRIPNUMBER           = l_tripnumber
      IMPORTING
        FRAMEDATA = l_framedata
        RETURN    = l_return
        STATUS    = l_status
      TABLES
        ADDINFO       = l_addinfo
        AMOUNTS       = l_amounts
        ATTACHMENTS   = l_attachments
        COSTDIST_MILE = l_costdist_mile
        COSTDIST_RECE = l_costdist_rece
        COSTDIST_STOP = l_costdist_stop
        COSTDIST_TRIP = l_costdist_trip
        DEDUCTIONS    = l_deductions
        EMP_INFO      = l_emp_info
        MILEAGE       = l_mileage
        RECEIPTS      = l_receipts
        STOPOVER      = l_stopover
        TEXT          = l_text
        TRANSPORT     = l_transport.

    IF mo_exit IS BOUND.
      mo_exit->after_trip_get_details( CHANGING
        calculate_amounts = l_calculate_amounts
        employeenumber = l_employeenumber
        get_trip_from_memory = l_get_trip_from_memory
        iv_stats = l_iv_stats
        language = l_language
        periodnumber = l_periodnumber
        tripnumber = l_tripnumber
        framedata = l_framedata
        return = l_return
        status = l_status
        addinfo = l_addinfo
        amounts = l_amounts
        attachments = l_attachments
        costdist_mile = l_costdist_mile
        costdist_rece = l_costdist_rece
        costdist_stop = l_costdist_stop
        costdist_trip = l_costdist_trip
        deductions = l_deductions
        emp_info = l_emp_info
        mileage = l_mileage
        receipts = l_receipts
        stopover = l_stopover
        text = l_text
        transport = l_transport ).
    ENDIF.

    framedata = l_framedata.
    return = l_return.
    status = l_status.
    addinfo = l_addinfo.
    amounts = l_amounts.
    attachments = l_attachments.
    costdist_mile = l_costdist_mile.
    costdist_rece = l_costdist_rece.
    costdist_stop = l_costdist_stop.
    costdist_trip = l_costdist_trip.
    deductions = l_deductions.
    emp_info = l_emp_info.
    mileage = l_mileage.
    receipts = l_receipts.
    stopover = l_stopover.
    text = l_text.
    transport = l_transport.
  ENDMETHOD.

  METHOD zif_zhr_trip~trip_create_from_data.
    DATA l_batch_input_only TYPE BAPITRVXXX-BOOLEAN.
    DATA l_batch_session_name TYPE APQI-GROUPID.
    DATA l_change TYPE BAPITRVHIS.
    DATA l_employeenumber TYPE BAPIEMPL-PERNR.
    DATA l_framedata TYPE BAPITRMAIN.
    DATA l_status TYPE BAPITRVSTA.
    DATA l_employeenumber TYPE BAPIEMPL-PERNR.
    DATA l_return TYPE BAPIRETURN.
    DATA l_tripnumber TYPE BAPITRIP-TRIPNO.
    DATA l_addinfo TYPE zif_zhr_types=>tt_bapitraddi.
    DATA l_advance TYPE zif_zhr_types=>tt_bapitrvsch.
    DATA l_costdist_mile TYPE zif_zhr_types=>tt_bapitrvcom.
    DATA l_costdist_rece TYPE zif_zhr_types=>tt_bapitrvcor.
    DATA l_costdist_stop TYPE zif_zhr_types=>tt_bapitrvcos.
    DATA l_costdist_trip TYPE zif_zhr_types=>tt_bapitrvcot.
    DATA l_deductions TYPE zif_zhr_types=>tt_bapitrvded.
    DATA l_mileage TYPE zif_zhr_types=>tt_bapitrvmil.
    DATA l_receipts TYPE zif_zhr_types=>tt_bapitrvrec.
    DATA l_receipts_jurcodes TYPE zif_zhr_types=>tt_bapijurcode.
    DATA l_receipts_service_provider TYPE zif_zhr_types=>tt_bapirecpayot.
    DATA l_stopover TYPE zif_zhr_types=>tt_bapitrvsto.
    DATA l_text TYPE zif_zhr_types=>tt_bapitrtext.
    DATA l_transport TYPE zif_zhr_types=>tt_bapitrvtrn.
    l_batch_input_only = batch_input_only.
    l_batch_session_name = batch_session_name.
    l_change = change.
    l_employeenumber = employeenumber.
    l_framedata = framedata.
    l_status = status.
    l_addinfo = addinfo.
    l_advance = advance.
    l_costdist_mile = costdist_mile.
    l_costdist_rece = costdist_rece.
    l_costdist_stop = costdist_stop.
    l_costdist_trip = costdist_trip.
    l_deductions = deductions.
    l_mileage = mileage.
    l_receipts = receipts.
    l_receipts_jurcodes = receipts_jurcodes.
    l_receipts_service_provider = receipts_service_provider.
    l_stopover = stopover.
    l_text = text.
    l_transport = transport.

    IF mo_exit IS BOUND.
      mo_exit->before_trip_create_from_data( CHANGING
        batch_input_only = l_batch_input_only
        batch_session_name = l_batch_session_name
        change = l_change
        employeenumber = l_employeenumber
        framedata = l_framedata
        status = l_status
        employeenumber = l_employeenumber
        return = l_return
        tripnumber = l_tripnumber
        addinfo = l_addinfo
        advance = l_advance
        costdist_mile = l_costdist_mile
        costdist_rece = l_costdist_rece
        costdist_stop = l_costdist_stop
        costdist_trip = l_costdist_trip
        deductions = l_deductions
        mileage = l_mileage
        receipts = l_receipts
        receipts_jurcodes = l_receipts_jurcodes
        receipts_service_provider = l_receipts_service_provider
        stopover = l_stopover
        text = l_text
        transport = l_transport ).
    ENDIF.

    CALL FUNCTION 'BAPI_TRIP_CREATE_FROM_DATA'
      EXPORTING
        BATCH_INPUT_ONLY   = l_batch_input_only
        BATCH_SESSION_NAME = l_batch_session_name
        CHANGE             = l_change
        EMPLOYEENUMBER     = l_employeenumber
        FRAMEDATA          = l_framedata
        STATUS             = l_status
      IMPORTING
        EMPLOYEENUMBER = l_employeenumber
        RETURN         = l_return
        TRIPNUMBER     = l_tripnumber
      TABLES
        ADDINFO                   = l_addinfo
        ADVANCE                   = l_advance
        COSTDIST_MILE             = l_costdist_mile
        COSTDIST_RECE             = l_costdist_rece
        COSTDIST_STOP             = l_costdist_stop
        COSTDIST_TRIP             = l_costdist_trip
        DEDUCTIONS                = l_deductions
        MILEAGE                   = l_mileage
        RECEIPTS                  = l_receipts
        RECEIPTS_JURCODES         = l_receipts_jurcodes
        RECEIPTS_SERVICE_PROVIDER = l_receipts_service_provider
        STOPOVER                  = l_stopover
        TEXT                      = l_text
        TRANSPORT                 = l_transport.

    IF mo_exit IS BOUND.
      mo_exit->after_trip_create_from_data( CHANGING
        batch_input_only = l_batch_input_only
        batch_session_name = l_batch_session_name
        change = l_change
        employeenumber = l_employeenumber
        framedata = l_framedata
        status = l_status
        employeenumber = l_employeenumber
        return = l_return
        tripnumber = l_tripnumber
        addinfo = l_addinfo
        advance = l_advance
        costdist_mile = l_costdist_mile
        costdist_rece = l_costdist_rece
        costdist_stop = l_costdist_stop
        costdist_trip = l_costdist_trip
        deductions = l_deductions
        mileage = l_mileage
        receipts = l_receipts
        receipts_jurcodes = l_receipts_jurcodes
        receipts_service_provider = l_receipts_service_provider
        stopover = l_stopover
        text = l_text
        transport = l_transport ).
    ENDIF.

    employeenumber = l_employeenumber.
    return = l_return.
    tripnumber = l_tripnumber.
    addinfo = l_addinfo.
    advance = l_advance.
    costdist_mile = l_costdist_mile.
    costdist_rece = l_costdist_rece.
    costdist_stop = l_costdist_stop.
    costdist_trip = l_costdist_trip.
    deductions = l_deductions.
    mileage = l_mileage.
    receipts = l_receipts.
    receipts_jurcodes = l_receipts_jurcodes.
    receipts_service_provider = l_receipts_service_provider.
    stopover = l_stopover.
    text = l_text.
    transport = l_transport.
  ENDMETHOD.

  METHOD zif_zhr_trip~trip_change_from_data.
    " BAPI_TRIP_CHANGE_FROM_DATA: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zhr_error( ).
  ENDMETHOD.

  METHOD zif_zhr_trip~trip_delete.
    DATA l_employeenumber TYPE BAPIEMPL-PERNR.
    DATA l_show_dialog TYPE BAPITRVXXX-SHOW_DIALOG.
    DATA l_tripnumber TYPE BAPITRVXXX-TRIPNO.
    DATA l_return TYPE BAPIRETURN.
    l_employeenumber = employeenumber.
    l_show_dialog = show_dialog.
    l_tripnumber = tripnumber.

    IF mo_exit IS BOUND.
      mo_exit->before_trip_delete( CHANGING
        employeenumber = l_employeenumber
        show_dialog = l_show_dialog
        tripnumber = l_tripnumber
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_TRIP_DELETE'
      EXPORTING
        EMPLOYEENUMBER = l_employeenumber
        SHOW_DIALOG    = l_show_dialog
        TRIPNUMBER     = l_tripnumber
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_trip_delete( CHANGING
        employeenumber = l_employeenumber
        show_dialog = l_show_dialog
        tripnumber = l_tripnumber
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zhr_trip~trip_approve.
    DATA l_employeenumber TYPE BAPIEMPL-PERNR.
    DATA l_periodnumber TYPE BAPITRVXXX-PERIOD.
    DATA l_tripnumber TYPE BAPITRVXXX-TRIPNO.
    DATA l_return TYPE BAPIRETURN.
    DATA l_status_new TYPE ANTRG.
    l_employeenumber = employeenumber.
    l_periodnumber = periodnumber.
    l_tripnumber = tripnumber.

    IF mo_exit IS BOUND.
      mo_exit->before_trip_approve( CHANGING
        employeenumber = l_employeenumber
        periodnumber = l_periodnumber
        tripnumber = l_tripnumber
        return = l_return
        status_new = l_status_new ).
    ENDIF.

    CALL FUNCTION 'BAPI_TRIP_APPROVE'
      EXPORTING
        EMPLOYEENUMBER = l_employeenumber
        PERIODNUMBER   = l_periodnumber
        TRIPNUMBER     = l_tripnumber
      IMPORTING
        RETURN     = l_return
        STATUS_NEW = l_status_new.

    IF mo_exit IS BOUND.
      mo_exit->after_trip_approve( CHANGING
        employeenumber = l_employeenumber
        periodnumber = l_periodnumber
        tripnumber = l_tripnumber
        return = l_return
        status_new = l_status_new ).
    ENDIF.

    return = l_return.
    status_new = l_status_new.
  ENDMETHOD.

ENDCLASS.
