*"* ZHR — Absence / Leave Request (BUS7027) adapter. Generated (phase 2).
*"* Optional zif_zhr_absence_exit runs before/after each FM call.
CLASS zcl_zhr_absence DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zhr_absence.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zhr_absence_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zhr_absence_exit.
ENDCLASS.

CLASS zcl_zhr_absence IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zhr_absence~absence_getdetail.
    DATA l_employeenumber TYPE BAPIP2001-PERNR.
    DATA l_lockindicator TYPE BAPIP2001-SPRPS.
    DATA l_objectid TYPE BAPIP2001-OBJPS.
    DATA l_recordnumber TYPE BAPIP2001-SEQNR.
    DATA l_subtype TYPE BAPIP2001-SUBTY.
    DATA l_validitybegin TYPE BAPIP2001-BEGDA.
    DATA l_validityend TYPE BAPIP2001-ENDDA.
    DATA l_absencedays TYPE BAPIP2001-ABWTG.
    DATA l_absencehours TYPE BAPIP2001-STDAZ.
    DATA l_absencetype TYPE BAPIP2001-AWART.
    DATA l_end TYPE BAPIP2001-ENDUZ.
    DATA l_nameofabsencetype TYPE BAPIP2001-NAMEOFAWART.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_start TYPE BAPIP2001-BEGUZ.
    l_employeenumber = employeenumber.
    l_lockindicator = lockindicator.
    l_objectid = objectid.
    l_recordnumber = recordnumber.
    l_subtype = subtype.
    l_validitybegin = validitybegin.
    l_validityend = validityend.

    IF mo_exit IS BOUND.
      mo_exit->before_absence_getdetail( CHANGING
        employeenumber = l_employeenumber
        lockindicator = l_lockindicator
        objectid = l_objectid
        recordnumber = l_recordnumber
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        absencedays = l_absencedays
        absencehours = l_absencehours
        absencetype = l_absencetype
        end = l_end
        nameofabsencetype = l_nameofabsencetype
        return = l_return
        start = l_start ).
    ENDIF.

    CALL FUNCTION 'BAPI_ABSENCE_GETDETAIL'
      EXPORTING
        EMPLOYEENUMBER = l_employeenumber
        LOCKINDICATOR  = l_lockindicator
        OBJECTID       = l_objectid
        RECORDNUMBER   = l_recordnumber
        SUBTYPE        = l_subtype
        VALIDITYBEGIN  = l_validitybegin
        VALIDITYEND    = l_validityend
      IMPORTING
        ABSENCEDAYS       = l_absencedays
        ABSENCEHOURS      = l_absencehours
        ABSENCETYPE       = l_absencetype
        END               = l_end
        NAMEOFABSENCETYPE = l_nameofabsencetype
        RETURN            = l_return
        START             = l_start.

    IF mo_exit IS BOUND.
      mo_exit->after_absence_getdetail( CHANGING
        employeenumber = l_employeenumber
        lockindicator = l_lockindicator
        objectid = l_objectid
        recordnumber = l_recordnumber
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        absencedays = l_absencedays
        absencehours = l_absencehours
        absencetype = l_absencetype
        end = l_end
        nameofabsencetype = l_nameofabsencetype
        return = l_return
        start = l_start ).
    ENDIF.

    absencedays = l_absencedays.
    absencehours = l_absencehours.
    absencetype = l_absencetype.
    end = l_end.
    nameofabsencetype = l_nameofabsencetype.
    return = l_return.
    start = l_start.
  ENDMETHOD.

  METHOD zif_zhr_absence~absence_getlist.
    DATA l_employeenumber TYPE BAPIP2001-PERNR.
    DATA l_subtype TYPE BAPIP2001-SUBTY.
    DATA l_timeintervalhigh TYPE BAPIP2001-ENDDA.
    DATA l_timeintervallow TYPE BAPIP2001-BEGDA.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_absenceempkey TYPE zif_zhr_types=>tt_bapipakey.
    l_employeenumber = employeenumber.
    l_subtype = subtype.
    l_timeintervalhigh = timeintervalhigh.
    l_timeintervallow = timeintervallow.
    l_absenceempkey = absenceempkey.

    IF mo_exit IS BOUND.
      mo_exit->before_absence_getlist( CHANGING
        employeenumber = l_employeenumber
        subtype = l_subtype
        timeintervalhigh = l_timeintervalhigh
        timeintervallow = l_timeintervallow
        return = l_return
        absenceempkey = l_absenceempkey ).
    ENDIF.

    CALL FUNCTION 'BAPI_ABSENCE_GETLIST'
      EXPORTING
        EMPLOYEENUMBER   = l_employeenumber
        SUBTYPE          = l_subtype
        TIMEINTERVALHIGH = l_timeintervalhigh
        TIMEINTERVALLOW  = l_timeintervallow
      IMPORTING
        RETURN = l_return
      TABLES
        ABSENCEEMPKEY = l_absenceempkey.

    IF mo_exit IS BOUND.
      mo_exit->after_absence_getlist( CHANGING
        employeenumber = l_employeenumber
        subtype = l_subtype
        timeintervalhigh = l_timeintervalhigh
        timeintervallow = l_timeintervallow
        return = l_return
        absenceempkey = l_absenceempkey ).
    ENDIF.

    return = l_return.
    absenceempkey = l_absenceempkey.
  ENDMETHOD.

  METHOD zif_zhr_absence~absence_create.
    DATA l_absencehours TYPE BAPIP2001-STDAZ.
    DATA l_absencetype TYPE BAPIP2001-AWART.
    DATA l_employeenumber TYPE BAPIP2001-PERNR.
    DATA l_end TYPE BAPIP2001-ENDUZ.
    DATA l_nocommit TYPE BAPI_STAND-NO_COMMIT.
    DATA l_start TYPE BAPIP2001-BEGUZ.
    DATA l_validitybegin TYPE BAPIP2001-BEGDA.
    DATA l_validityend TYPE BAPIP2001-ENDDA.
    DATA l_employeenumber TYPE BAPIP2001-PERNR.
    DATA l_lockindicator TYPE BAPIP2001-SPRPS.
    DATA l_objectid TYPE BAPIP2001-OBJPS.
    DATA l_recordnumber TYPE BAPIP2001-SEQNR.
    DATA l_return TYPE BAPIRETURN1.
    DATA l_subtype TYPE BAPIP2001-SUBTY.
    DATA l_validitybegin TYPE BAPIP2001-BEGDA.
    DATA l_validityend TYPE BAPIP2001-ENDDA.
    l_absencehours = absencehours.
    l_absencetype = absencetype.
    l_employeenumber = employeenumber.
    l_end = end.
    l_nocommit = nocommit.
    l_start = start.
    l_validitybegin = validitybegin.
    l_validityend = validityend.

    IF mo_exit IS BOUND.
      mo_exit->before_absence_create( CHANGING
        absencehours = l_absencehours
        absencetype = l_absencetype
        employeenumber = l_employeenumber
        end = l_end
        nocommit = l_nocommit
        start = l_start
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

    CALL FUNCTION 'BAPI_ABSENCE_CREATE'
      EXPORTING
        ABSENCEHOURS   = l_absencehours
        ABSENCETYPE    = l_absencetype
        EMPLOYEENUMBER = l_employeenumber
        END            = l_end
        NOCOMMIT       = l_nocommit
        START          = l_start
        VALIDITYBEGIN  = l_validitybegin
        VALIDITYEND    = l_validityend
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
      mo_exit->after_absence_create( CHANGING
        absencehours = l_absencehours
        absencetype = l_absencetype
        employeenumber = l_employeenumber
        end = l_end
        nocommit = l_nocommit
        start = l_start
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

  METHOD zif_zhr_absence~absence_change.
    DATA l_absencehours TYPE BAPIP2001-STDAZ.
    DATA l_employeenumber TYPE BAPIP2001-PERNR.
    DATA l_end TYPE BAPIP2001-ENDUZ.
    DATA l_lockindicator TYPE BAPIP2001-SPRPS.
    DATA l_nocommit TYPE BAPI_STAND-NO_COMMIT.
    DATA l_objectid TYPE BAPIP2001-OBJPS.
    DATA l_recordnumber TYPE BAPIP2001-SEQNR.
    DATA l_start TYPE BAPIP2001-BEGUZ.
    DATA l_subtype TYPE BAPIP2001-SUBTY.
    DATA l_validitybegin TYPE BAPIP2001-BEGDA.
    DATA l_validityend TYPE BAPIP2001-ENDDA.
    DATA l_return TYPE BAPIRETURN1.
    l_absencehours = absencehours.
    l_employeenumber = employeenumber.
    l_end = end.
    l_lockindicator = lockindicator.
    l_nocommit = nocommit.
    l_objectid = objectid.
    l_recordnumber = recordnumber.
    l_start = start.
    l_subtype = subtype.
    l_validitybegin = validitybegin.
    l_validityend = validityend.

    IF mo_exit IS BOUND.
      mo_exit->before_absence_change( CHANGING
        absencehours = l_absencehours
        employeenumber = l_employeenumber
        end = l_end
        lockindicator = l_lockindicator
        nocommit = l_nocommit
        objectid = l_objectid
        recordnumber = l_recordnumber
        start = l_start
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_ABSENCE_CHANGE'
      EXPORTING
        ABSENCEHOURS   = l_absencehours
        EMPLOYEENUMBER = l_employeenumber
        END            = l_end
        LOCKINDICATOR  = l_lockindicator
        NOCOMMIT       = l_nocommit
        OBJECTID       = l_objectid
        RECORDNUMBER   = l_recordnumber
        START          = l_start
        SUBTYPE        = l_subtype
        VALIDITYBEGIN  = l_validitybegin
        VALIDITYEND    = l_validityend
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_absence_change( CHANGING
        absencehours = l_absencehours
        employeenumber = l_employeenumber
        end = l_end
        lockindicator = l_lockindicator
        nocommit = l_nocommit
        objectid = l_objectid
        recordnumber = l_recordnumber
        start = l_start
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zhr_absence~absence_approve.
    DATA l_employeenumber TYPE BAPIP2001-PERNR.
    DATA l_lockindicator TYPE BAPIP2001-SPRPS.
    DATA l_nocommit TYPE BAPI_STAND-NO_COMMIT.
    DATA l_objectid TYPE BAPIP2001-OBJPS.
    DATA l_recordnumber TYPE BAPIP2001-SEQNR.
    DATA l_subtype TYPE BAPIP2001-SUBTY.
    DATA l_validitybegin TYPE BAPIP2001-BEGDA.
    DATA l_validityend TYPE BAPIP2001-ENDDA.
    DATA l_return TYPE BAPIRETURN1.
    l_employeenumber = employeenumber.
    l_lockindicator = lockindicator.
    l_nocommit = nocommit.
    l_objectid = objectid.
    l_recordnumber = recordnumber.
    l_subtype = subtype.
    l_validitybegin = validitybegin.
    l_validityend = validityend.

    IF mo_exit IS BOUND.
      mo_exit->before_absence_approve( CHANGING
        employeenumber = l_employeenumber
        lockindicator = l_lockindicator
        nocommit = l_nocommit
        objectid = l_objectid
        recordnumber = l_recordnumber
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_ABSENCE_APPROVE'
      EXPORTING
        EMPLOYEENUMBER = l_employeenumber
        LOCKINDICATOR  = l_lockindicator
        NOCOMMIT       = l_nocommit
        OBJECTID       = l_objectid
        RECORDNUMBER   = l_recordnumber
        SUBTYPE        = l_subtype
        VALIDITYBEGIN  = l_validitybegin
        VALIDITYEND    = l_validityend
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_absence_approve( CHANGING
        employeenumber = l_employeenumber
        lockindicator = l_lockindicator
        nocommit = l_nocommit
        objectid = l_objectid
        recordnumber = l_recordnumber
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

  METHOD zif_zhr_absence~absence_delete.
    DATA l_employeenumber TYPE BAPIP2001-PERNR.
    DATA l_lockindicator TYPE BAPIP2001-SPRPS.
    DATA l_nocommit TYPE BAPI_STAND-NO_COMMIT.
    DATA l_objectid TYPE BAPIP2001-OBJPS.
    DATA l_recordnumber TYPE BAPIP2001-SEQNR.
    DATA l_subtype TYPE BAPIP2001-SUBTY.
    DATA l_validitybegin TYPE BAPIP2001-BEGDA.
    DATA l_validityend TYPE BAPIP2001-ENDDA.
    DATA l_return TYPE BAPIRETURN1.
    l_employeenumber = employeenumber.
    l_lockindicator = lockindicator.
    l_nocommit = nocommit.
    l_objectid = objectid.
    l_recordnumber = recordnumber.
    l_subtype = subtype.
    l_validitybegin = validitybegin.
    l_validityend = validityend.

    IF mo_exit IS BOUND.
      mo_exit->before_absence_delete( CHANGING
        employeenumber = l_employeenumber
        lockindicator = l_lockindicator
        nocommit = l_nocommit
        objectid = l_objectid
        recordnumber = l_recordnumber
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        return = l_return ).
    ENDIF.

    CALL FUNCTION 'BAPI_ABSENCE_DELETE'
      EXPORTING
        EMPLOYEENUMBER = l_employeenumber
        LOCKINDICATOR  = l_lockindicator
        NOCOMMIT       = l_nocommit
        OBJECTID       = l_objectid
        RECORDNUMBER   = l_recordnumber
        SUBTYPE        = l_subtype
        VALIDITYBEGIN  = l_validitybegin
        VALIDITYEND    = l_validityend
      IMPORTING
        RETURN = l_return.

    IF mo_exit IS BOUND.
      mo_exit->after_absence_delete( CHANGING
        employeenumber = l_employeenumber
        lockindicator = l_lockindicator
        nocommit = l_nocommit
        objectid = l_objectid
        recordnumber = l_recordnumber
        subtype = l_subtype
        validitybegin = l_validitybegin
        validityend = l_validityend
        return = l_return ).
    ENDIF.

    return = l_return.
  ENDMETHOD.

ENDCLASS.
