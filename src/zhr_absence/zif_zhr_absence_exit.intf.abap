*"* ZHR — Absence / Leave Request (BUS7027) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zhr_absence constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zhr_absence_exit PUBLIC.

  METHODS before_absence_getdetail
    CHANGING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !absencedays TYPE BAPIP2001-ABWTG
      !absencehours TYPE BAPIP2001-STDAZ
      !absencetype TYPE BAPIP2001-AWART
      !end TYPE BAPIP2001-ENDUZ
      !nameofabsencetype TYPE BAPIP2001-NAMEOFAWART
      !return TYPE BAPIRETURN1
      !start TYPE BAPIP2001-BEGUZ.
  METHODS after_absence_getdetail
    CHANGING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !absencedays TYPE BAPIP2001-ABWTG
      !absencehours TYPE BAPIP2001-STDAZ
      !absencetype TYPE BAPIP2001-AWART
      !end TYPE BAPIP2001-ENDUZ
      !nameofabsencetype TYPE BAPIP2001-NAMEOFAWART
      !return TYPE BAPIRETURN1
      !start TYPE BAPIP2001-BEGUZ.

  METHODS before_absence_getlist
    CHANGING
      !employeenumber TYPE BAPIP2001-PERNR
      !subtype TYPE BAPIP2001-SUBTY
      !timeintervalhigh TYPE BAPIP2001-ENDDA
      !timeintervallow TYPE BAPIP2001-BEGDA
      !return TYPE BAPIRETURN1
      !absenceempkey TYPE zif_zhr_types=>tt_bapipakey.
  METHODS after_absence_getlist
    CHANGING
      !employeenumber TYPE BAPIP2001-PERNR
      !subtype TYPE BAPIP2001-SUBTY
      !timeintervalhigh TYPE BAPIP2001-ENDDA
      !timeintervallow TYPE BAPIP2001-BEGDA
      !return TYPE BAPIRETURN1
      !absenceempkey TYPE zif_zhr_types=>tt_bapipakey.

  METHODS before_absence_create
    CHANGING
      !absencehours TYPE BAPIP2001-STDAZ
      !absencetype TYPE BAPIP2001-AWART
      !employeenumber TYPE BAPIP2001-PERNR
      !end TYPE BAPIP2001-ENDUZ
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !start TYPE BAPIP2001-BEGUZ
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !return TYPE BAPIRETURN1
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA.
  METHODS after_absence_create
    CHANGING
      !absencehours TYPE BAPIP2001-STDAZ
      !absencetype TYPE BAPIP2001-AWART
      !employeenumber TYPE BAPIP2001-PERNR
      !end TYPE BAPIP2001-ENDUZ
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !start TYPE BAPIP2001-BEGUZ
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !return TYPE BAPIRETURN1
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA.

  METHODS before_absence_change
    CHANGING
      !absencehours TYPE BAPIP2001-STDAZ
      !employeenumber TYPE BAPIP2001-PERNR
      !end TYPE BAPIP2001-ENDUZ
      !lockindicator TYPE BAPIP2001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !start TYPE BAPIP2001-BEGUZ
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !return TYPE BAPIRETURN1.
  METHODS after_absence_change
    CHANGING
      !absencehours TYPE BAPIP2001-STDAZ
      !employeenumber TYPE BAPIP2001-PERNR
      !end TYPE BAPIP2001-ENDUZ
      !lockindicator TYPE BAPIP2001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !start TYPE BAPIP2001-BEGUZ
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !return TYPE BAPIRETURN1.

  METHODS before_absence_approve
    CHANGING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !return TYPE BAPIRETURN1.
  METHODS after_absence_approve
    CHANGING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !return TYPE BAPIRETURN1.

  METHODS before_absence_delete
    CHANGING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !return TYPE BAPIRETURN1.
  METHODS after_absence_delete
    CHANGING
      !employeenumber TYPE BAPIP2001-PERNR
      !lockindicator TYPE BAPIP2001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !objectid TYPE BAPIP2001-OBJPS
      !recordnumber TYPE BAPIP2001-SEQNR
      !subtype TYPE BAPIP2001-SUBTY
      !validitybegin TYPE BAPIP2001-BEGDA
      !validityend TYPE BAPIP2001-ENDDA
      !return TYPE BAPIRETURN1.

ENDINTERFACE.
