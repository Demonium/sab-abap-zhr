*"* ZHR — Employee (BUS1065) adapter. Generated (phase 2).
*"* Optional zif_zhr_emp_exit runs before/after each FM call.
CLASS zcl_zhr_emp DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zhr_emp.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zhr_emp_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zhr_emp_exit.
ENDCLASS.

CLASS zcl_zhr_emp IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zhr_emp~employee_getdata.
    DATA l_authority_check TYPE CHAR1.
    DATA l_blding_no TYPE BAPIEMPLB-BLDING_NO.
    DATA l_costcenter TYPE BAPIEMPLB-COSTCENTER.
    DATA l_date TYPE BAPIEMPLB-DATE.
    DATA l_employee_id TYPE BAPIEMPLB-PERNO.
    DATA l_extension TYPE BAPIEMPLB-EXTENSION.
    DATA l_fstname_m TYPE BAPIEMPLB-FSTNAME_M.
    DATA l_fst_name_k TYPE BAPIEMPLB-FST_NAME_K.
    DATA l_fst_name_r TYPE BAPIEMPLB-FST_NAME_R.
    DATA l_jobtxt TYPE BAPIEMPLB-JOBTXT.
    DATA l_jobtxt_lg TYPE BAPIP0001B-JOBTXT.
    DATA l_lastname_m TYPE BAPIEMPLB-LASTNAME_M.
    DATA l_liplate_no TYPE BAPIEMPLB-LIPLATE_NO.
    DATA l_lst_name_k TYPE BAPIEMPLB-LST_NAME_K.
    DATA l_lst_name_r TYPE BAPIEMPLB-LST_NAME_R.
    DATA l_orgtxt TYPE BAPIEMPLB-ORGTXT.
    DATA l_orgtxt_lg TYPE BAPIP0001B-ORGTXT.
    DATA l_phone_no TYPE BAPIEMPLB-PHONE_NO.
    DATA l_postxt TYPE BAPIEMPLB-POSTXT.
    DATA l_postxt_lg TYPE BAPIP0001B-POSTXT.
    DATA l_readdb TYPE BAPIEMPLB-READDB.
    DATA l_room_no TYPE BAPIEMPLB-ROOM_NO.
    DATA l_userid TYPE BAPIEMPLB-USERID.
    DATA l_return TYPE BAPIRETURN.
    DATA l_archivelink TYPE zif_zhr_types=>tt_bapitoav0.
    DATA l_communication TYPE zif_zhr_types=>tt_bapip0105b.
    DATA l_internal_control TYPE zif_zhr_types=>tt_bapip0032b.
    DATA l_org_assignment TYPE zif_zhr_types=>tt_bapip0001b.
    DATA l_personal_data TYPE zif_zhr_types=>tt_bapip0002b.
    l_authority_check = authority_check.
    l_blding_no = blding_no.
    l_costcenter = costcenter.
    l_date = date.
    l_employee_id = employee_id.
    l_extension = extension.
    l_fstname_m = fstname_m.
    l_fst_name_k = fst_name_k.
    l_fst_name_r = fst_name_r.
    l_jobtxt = jobtxt.
    l_jobtxt_lg = jobtxt_lg.
    l_lastname_m = lastname_m.
    l_liplate_no = liplate_no.
    l_lst_name_k = lst_name_k.
    l_lst_name_r = lst_name_r.
    l_orgtxt = orgtxt.
    l_orgtxt_lg = orgtxt_lg.
    l_phone_no = phone_no.
    l_postxt = postxt.
    l_postxt_lg = postxt_lg.
    l_readdb = readdb.
    l_room_no = room_no.
    l_userid = userid.
    l_archivelink = archivelink.
    l_communication = communication.
    l_internal_control = internal_control.
    l_org_assignment = org_assignment.
    l_personal_data = personal_data.

    IF mo_exit IS BOUND.
      mo_exit->before_employee_getdata( CHANGING
        authority_check = l_authority_check
        blding_no = l_blding_no
        costcenter = l_costcenter
        date = l_date
        employee_id = l_employee_id
        extension = l_extension
        fstname_m = l_fstname_m
        fst_name_k = l_fst_name_k
        fst_name_r = l_fst_name_r
        jobtxt = l_jobtxt
        jobtxt_lg = l_jobtxt_lg
        lastname_m = l_lastname_m
        liplate_no = l_liplate_no
        lst_name_k = l_lst_name_k
        lst_name_r = l_lst_name_r
        orgtxt = l_orgtxt
        orgtxt_lg = l_orgtxt_lg
        phone_no = l_phone_no
        postxt = l_postxt
        postxt_lg = l_postxt_lg
        readdb = l_readdb
        room_no = l_room_no
        userid = l_userid
        return = l_return
        archivelink = l_archivelink
        communication = l_communication
        internal_control = l_internal_control
        org_assignment = l_org_assignment
        personal_data = l_personal_data ).
    ENDIF.

    CALL FUNCTION 'BAPI_EMPLOYEE_GETDATA'
      EXPORTING
        AUTHORITY_CHECK = l_authority_check
        BLDING_NO       = l_blding_no
        COSTCENTER      = l_costcenter
        DATE            = l_date
        EMPLOYEE_ID     = l_employee_id
        EXTENSION       = l_extension
        FSTNAME_M       = l_fstname_m
        FST_NAME_K      = l_fst_name_k
        FST_NAME_R      = l_fst_name_r
        JOBTXT          = l_jobtxt
        JOBTXT_LG       = l_jobtxt_lg
        LASTNAME_M      = l_lastname_m
        LIPLATE_NO      = l_liplate_no
        LST_NAME_K      = l_lst_name_k
        LST_NAME_R      = l_lst_name_r
        ORGTXT          = l_orgtxt
        ORGTXT_LG       = l_orgtxt_lg
        PHONE_NO        = l_phone_no
        POSTXT          = l_postxt
        POSTXT_LG       = l_postxt_lg
        READDB          = l_readdb
        ROOM_NO         = l_room_no
        USERID          = l_userid
      IMPORTING
        RETURN = l_return
      TABLES
        ARCHIVELINK      = l_archivelink
        COMMUNICATION    = l_communication
        INTERNAL_CONTROL = l_internal_control
        ORG_ASSIGNMENT   = l_org_assignment
        PERSONAL_DATA    = l_personal_data.

    IF mo_exit IS BOUND.
      mo_exit->after_employee_getdata( CHANGING
        authority_check = l_authority_check
        blding_no = l_blding_no
        costcenter = l_costcenter
        date = l_date
        employee_id = l_employee_id
        extension = l_extension
        fstname_m = l_fstname_m
        fst_name_k = l_fst_name_k
        fst_name_r = l_fst_name_r
        jobtxt = l_jobtxt
        jobtxt_lg = l_jobtxt_lg
        lastname_m = l_lastname_m
        liplate_no = l_liplate_no
        lst_name_k = l_lst_name_k
        lst_name_r = l_lst_name_r
        orgtxt = l_orgtxt
        orgtxt_lg = l_orgtxt_lg
        phone_no = l_phone_no
        postxt = l_postxt
        postxt_lg = l_postxt_lg
        readdb = l_readdb
        room_no = l_room_no
        userid = l_userid
        return = l_return
        archivelink = l_archivelink
        communication = l_communication
        internal_control = l_internal_control
        org_assignment = l_org_assignment
        personal_data = l_personal_data ).
    ENDIF.

    return = l_return.
    archivelink = l_archivelink.
    communication = l_communication.
    internal_control = l_internal_control.
    org_assignment = l_org_assignment.
    personal_data = l_personal_data.
  ENDMETHOD.

  METHOD zif_zhr_emp~employee_enqueue.
    DATA l_number TYPE BAPIP0001-PERNR.
    DATA l_return TYPE BAPIRETURN1.
    l_number = number.

    IF mo_exit IS BOUND.
      mo_exit->before_employee_enqueue( CHANGING
        number = l_number
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_EMPLOYEE_ENQUEUE'
      EXPORTING
        NUMBER = l_number
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_employee_enqueue( CHANGING
        number = l_number
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zhr_emp~employee_dequeue.
    DATA l_number TYPE BAPIP0001-PERNR.
    DATA l_return TYPE BAPIRETURN1.
    l_number = number.

    IF mo_exit IS BOUND.
      mo_exit->before_employee_dequeue( CHANGING
        number = l_number
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_EMPLOYEE_DEQUEUE'
      EXPORTING
        NUMBER = l_number
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_employee_dequeue( CHANGING
        number = l_number
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zhr_emp~hr_infotype_operation.
    DATA l_dialog_mode TYPE C.
    DATA l_infty TYPE PRELP-INFTY.
    DATA l_lockindicator TYPE P0001-SPRPS.
    DATA l_nocommit TYPE BAPI_STAND-NO_COMMIT.
    DATA l_number TYPE P0001-PERNR.
    DATA l_objectid TYPE P0001-OBJPS.
    DATA l_operation TYPE PSPAR-ACTIO.
    DATA l_record TYPE string.
    DATA l_recordnumber TYPE P0001-SEQNR.
    DATA l_secondary_record TYPE string.
    DATA l_subtype TYPE P0001-SUBTY.
    DATA l_tclas TYPE PSPAR-TCLAS.
    DATA l_validitybegin TYPE P0001-BEGDA.
    DATA l_validityend TYPE P0001-ENDDA.
    DATA l_view_identifier TYPE P0003-VIEKN.
    DATA l_key TYPE BAPIPAKEY.
    DATA l_return TYPE BAPIRETURN1.
    l_dialog_mode = dialog_mode.
    l_infty = infty.
    l_lockindicator = lockindicator.
    l_nocommit = nocommit.
    l_number = number.
    l_objectid = objectid.
    l_operation = operation.
    l_record = record.
    l_recordnumber = recordnumber.
    l_secondary_record = secondary_record.
    l_subtype = subtype.
    l_tclas = tclas.
    l_validitybegin = validitybegin.
    l_validityend = validityend.
    l_view_identifier = view_identifier.

    IF mo_exit IS BOUND.
      mo_exit->before_hr_infotype_operation( CHANGING
        dialog_mode = l_dialog_mode
        infty = l_infty
        lockindicator = l_lockindicator
        nocommit = l_nocommit
        number = l_number
        objectid = l_objectid
        operation = l_operation
        record = l_record
        recordnumber = l_recordnumber
        secondary_record = l_secondary_record
        subtype = l_subtype
        tclas = l_tclas
        validitybegin = l_validitybegin
        validityend = l_validityend
        view_identifier = l_view_identifier
        key = l_key
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'HR_INFOTYPE_OPERATION'
      EXPORTING
        DIALOG_MODE      = l_dialog_mode
        INFTY            = l_infty
        LOCKINDICATOR    = l_lockindicator
        NOCOMMIT         = l_nocommit
        NUMBER           = l_number
        OBJECTID         = l_objectid
        OPERATION        = l_operation
        RECORD           = l_record
        RECORDNUMBER     = l_recordnumber
        SECONDARY_RECORD = l_secondary_record
        SUBTYPE          = l_subtype
        TCLAS            = l_tclas
        VALIDITYBEGIN    = l_validitybegin
        VALIDITYEND      = l_validityend
        VIEW_IDENTIFIER  = l_view_identifier
      IMPORTING
        KEY    = l_key
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_hr_infotype_operation( CHANGING
        dialog_mode = l_dialog_mode
        infty = l_infty
        lockindicator = l_lockindicator
        nocommit = l_nocommit
        number = l_number
        objectid = l_objectid
        operation = l_operation
        record = l_record
        recordnumber = l_recordnumber
        secondary_record = l_secondary_record
        subtype = l_subtype
        tclas = l_tclas
        validitybegin = l_validitybegin
        validityend = l_validityend
        view_identifier = l_view_identifier
        key = l_key
        return = l_return ).
    ENDIF.

    key = l_key.
    return = l_return.
  ENDMETHOD.

  METHOD zif_zhr_emp~emplcomm_create.
    DATA l_communicationid TYPE BAPIP0105N-ID.
    DATA l_employeenumber TYPE BAPIP0105N-EMPLOYEENO.
    DATA l_nocommit TYPE BAPI_STAND-NO_COMMIT.
    DATA l_subtype TYPE BAPIP0105N-SUBTYPE.
    DATA l_validitybegin TYPE BAPIP0105N-VALIDBEGIN.
    DATA l_validityend TYPE BAPIP0105N-VALIDEND.
    DATA l_employeenumber TYPE BAPIP0105N-EMPLOYEENO.
    DATA l_lockindicator TYPE BAPIP0105N-LOCKINDIC.
    DATA l_objectid TYPE BAPIP0105N-OBJECTID.
    DATA l_recordnumber TYPE BAPIP0105N-RECORDNR.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_subtype TYPE BAPIP0105N-SUBTYPE.
    DATA l_validitybegin TYPE BAPIP0105N-VALIDBEGIN.
    DATA l_validityend TYPE BAPIP0105N-VALIDEND.
    l_communicationid = communicationid.
    l_employeenumber = employeenumber.
    l_nocommit = nocommit.
    l_subtype = subtype.
    l_validitybegin = validitybegin.
    l_validityend = validityend.

    IF mo_exit IS BOUND.
      mo_exit->before_emplcomm_create( CHANGING
        communicationid = l_communicationid
        employeenumber = l_employeenumber
        nocommit = l_nocommit
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        employeenumber = l_employeenumber
        lockindicator = l_lockindicator
        objectid = l_objectid
        recordnumber = l_recordnumber
        return = l_return
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend ).
    ENDIF.

    CALL FUNCTION 'BAPI_EMPLCOMM_CREATE'
      EXPORTING
        COMMUNICATIONID = l_communicationid
        EMPLOYEENUMBER  = l_employeenumber
        NOCOMMIT        = l_nocommit
        SUBTYPE         = l_subtype
        VALIDITYBEGIN   = l_validitybegin
        VALIDITYEND     = l_validityend
      IMPORTING
        EMPLOYEENUMBER = l_employeenumber
        LOCKINDICATOR  = l_lockindicator
        OBJECTID       = l_objectid
        RECORDNUMBER   = l_recordnumber
        RETURN         = l_return
        SUBTYPE        = l_subtype
        VALIDITYBEGIN  = l_validitybegin
        VALIDITYEND    = l_validityend.

    IF mo_exit IS BOUND.
      mo_exit->after_emplcomm_create( CHANGING
        communicationid = l_communicationid
        employeenumber = l_employeenumber
        nocommit = l_nocommit
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        employeenumber = l_employeenumber
        lockindicator = l_lockindicator
        objectid = l_objectid
        recordnumber = l_recordnumber
        return = l_return
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend ).
    ENDIF.

    employeenumber = l_employeenumber.
    lockindicator = l_lockindicator.
    objectid = l_objectid.
    recordnumber = l_recordnumber.
    return = l_return.
    subtype = l_subtype.
    validitybegin = l_validitybegin.
    validityend = l_validityend.
  ENDMETHOD.

ENDCLASS.
