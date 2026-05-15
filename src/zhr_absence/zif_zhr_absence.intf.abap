*"* ZHR — Absence / Leave Request (BUS7027) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zhr_absence PUBLIC.

  "! Wraps BAPI_ABSENCE_GETDETAIL.
  METHODS absence_getdetail
    IMPORTING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
    EXPORTING
      !absencedays TYPE BAPIP2001-ABWTG
      !absencehours TYPE BAPIP2001-STDAZ
      !absencetype TYPE BAPIP2001-AWART
      !end TYPE BAPIP2001-ENDUZ
      !nameofabsencetype TYPE BAPIP2001-NAMEOFAWART
      !return TYPE BAPIRETURN1
      !start TYPE BAPIP2001-BEGUZ
    RAISING zcx_zhr_error.

  "! Wraps BAPI_ABSENCE_GETLIST.
  METHODS absence_getlist
    IMPORTING
      !employeenumber TYPE BAPIP2001-PERNR
      !subtype TYPE BAPIP2001-SUBTY OPTIONAL
      !timeintervalhigh TYPE BAPIP2001-ENDDA OPTIONAL
      !timeintervallow TYPE BAPIP2001-BEGDA OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN1
    CHANGING
      !absenceempkey TYPE zif_zhr_types=>tt_bapipakey
    RAISING zcx_zhr_error.

  "! Wraps BAPI_ABSENCE_CREATE.
  METHODS absence_create
    IMPORTING
      !absencehours TYPE BAPIP2001-STDAZ OPTIONAL
      !absencetype TYPE BAPIP2001-AWART
      !employeenumber TYPE BAPIP2001-PERNR
      !end TYPE BAPIP2001-ENDUZ OPTIONAL
      !nocommit TYPE BAPI_STAND-NO_COMMIT OPTIONAL
      !start TYPE BAPIP2001-BEGUZ OPTIONAL
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
    EXPORTING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !return TYPE BAPIRETURN1
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
    RAISING zcx_zhr_error.

  "! Wraps BAPI_ABSENCE_CHANGE.
  METHODS absence_change
    IMPORTING
      !absencehours TYPE BAPIP2001-STDAZ OPTIONAL
      !employeenumber TYPE BAPIP2001-PERNR
      !end TYPE BAPIP2001-ENDUZ OPTIONAL
      !lockindicator TYPE BAPIP2001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT OPTIONAL
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !start TYPE BAPIP2001-BEGUZ OPTIONAL
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
    EXPORTING
      !return TYPE BAPIRETURN1
    RAISING zcx_zhr_error.

  "! Wraps BAPI_ABSENCE_APPROVE.
  METHODS absence_approve
    IMPORTING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT OPTIONAL
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
    EXPORTING
      !return TYPE BAPIRETURN1
    RAISING zcx_zhr_error.

  "! Wraps BAPI_ABSENCE_DELETE.
  METHODS absence_delete
    IMPORTING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT OPTIONAL
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
    EXPORTING
      !return TYPE BAPIRETURN1
    RAISING zcx_zhr_error.

ENDINTERFACE.
