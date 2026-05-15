*"* ZHR — Employee (BUS1065) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zhr_emp constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zhr_emp_exit PUBLIC.

  METHODS before_employee_getdata
    CHANGING
      !authority_check TYPE CHAR1
      !blding_no TYPE BAPIEMPLB-BLDING_NO
      !costcenter TYPE BAPIEMPLB-COSTCENTER
      !date TYPE BAPIEMPLB-DATE
      !employee_id TYPE BAPIEMPLB-PERNO
      !extension TYPE BAPIEMPLB-EXTENSION
      !fstname_m TYPE BAPIEMPLB-FSTNAME_M
      !fst_name_k TYPE BAPIEMPLB-FST_NAME_K
      !fst_name_r TYPE BAPIEMPLB-FST_NAME_R
      !jobtxt TYPE BAPIEMPLB-JOBTXT
      !jobtxt_lg TYPE BAPIP0001B-JOBTXT
      !lastname_m TYPE BAPIEMPLB-LASTNAME_M
      !liplate_no TYPE BAPIEMPLB-LIPLATE_NO
      !lst_name_k TYPE BAPIEMPLB-LST_NAME_K
      !lst_name_r TYPE BAPIEMPLB-LST_NAME_R
      !orgtxt TYPE BAPIEMPLB-ORGTXT
      !orgtxt_lg TYPE BAPIP0001B-ORGTXT
      !phone_no TYPE BAPIEMPLB-PHONE_NO
      !postxt TYPE BAPIEMPLB-POSTXT
      !postxt_lg TYPE BAPIP0001B-POSTXT
      !readdb TYPE BAPIEMPLB-READDB
      !room_no TYPE BAPIEMPLB-ROOM_NO
      !userid TYPE BAPIEMPLB-USERID
      !return TYPE BAPIRETURN
      !archivelink TYPE zif_zhr_types=>tt_bapitoav0
      !communication TYPE zif_zhr_types=>tt_bapip0105b
      !internal_control TYPE zif_zhr_types=>tt_bapip0032b
      !org_assignment TYPE zif_zhr_types=>tt_bapip0001b
      !personal_data TYPE zif_zhr_types=>tt_bapip0002b.
  METHODS after_employee_getdata
    CHANGING
      !authority_check TYPE CHAR1
      !blding_no TYPE BAPIEMPLB-BLDING_NO
      !costcenter TYPE BAPIEMPLB-COSTCENTER
      !date TYPE BAPIEMPLB-DATE
      !employee_id TYPE BAPIEMPLB-PERNO
      !extension TYPE BAPIEMPLB-EXTENSION
      !fstname_m TYPE BAPIEMPLB-FSTNAME_M
      !fst_name_k TYPE BAPIEMPLB-FST_NAME_K
      !fst_name_r TYPE BAPIEMPLB-FST_NAME_R
      !jobtxt TYPE BAPIEMPLB-JOBTXT
      !jobtxt_lg TYPE BAPIP0001B-JOBTXT
      !lastname_m TYPE BAPIEMPLB-LASTNAME_M
      !liplate_no TYPE BAPIEMPLB-LIPLATE_NO
      !lst_name_k TYPE BAPIEMPLB-LST_NAME_K
      !lst_name_r TYPE BAPIEMPLB-LST_NAME_R
      !orgtxt TYPE BAPIEMPLB-ORGTXT
      !orgtxt_lg TYPE BAPIP0001B-ORGTXT
      !phone_no TYPE BAPIEMPLB-PHONE_NO
      !postxt TYPE BAPIEMPLB-POSTXT
      !postxt_lg TYPE BAPIP0001B-POSTXT
      !readdb TYPE BAPIEMPLB-READDB
      !room_no TYPE BAPIEMPLB-ROOM_NO
      !userid TYPE BAPIEMPLB-USERID
      !return TYPE BAPIRETURN
      !archivelink TYPE zif_zhr_types=>tt_bapitoav0
      !communication TYPE zif_zhr_types=>tt_bapip0105b
      !internal_control TYPE zif_zhr_types=>tt_bapip0032b
      !org_assignment TYPE zif_zhr_types=>tt_bapip0001b
      !personal_data TYPE zif_zhr_types=>tt_bapip0002b.

  METHODS before_employee_enqueue
    CHANGING
      !number TYPE BAPIP0001-PERNR
      !return TYPE BAPIRETURN1.
  METHODS after_employee_enqueue
    CHANGING
      !number TYPE BAPIP0001-PERNR
      !return TYPE BAPIRETURN1.

  METHODS before_employee_dequeue
    CHANGING
      !number TYPE BAPIP0001-PERNR
      !return TYPE BAPIRETURN1.
  METHODS after_employee_dequeue
    CHANGING
      !number TYPE BAPIP0001-PERNR
      !return TYPE BAPIRETURN1.

  METHODS before_hr_infotype_operation
    CHANGING
      !dialog_mode TYPE C
      !infty TYPE PRELP-INFTY
      !lockindicator TYPE P0001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !number TYPE P0001-PERNR
      !objectid TYPE P0001-OBJPS
      !operation TYPE PSPAR-ACTIO
      !record TYPE string
      !recordnumber TYPE P0001-SEQNR
      !secondary_record TYPE string
      !subtype TYPE P0001-SUBTY
      !tclas TYPE PSPAR-TCLAS
      !validitybegin TYPE P0001-BEGDA
      !validityend TYPE P0001-ENDDA
      !view_identifier TYPE P0003-VIEKN
      !key TYPE BAPIPAKEY
      !return TYPE BAPIRETURN1.
  METHODS after_hr_infotype_operation
    CHANGING
      !dialog_mode TYPE C
      !infty TYPE PRELP-INFTY
      !lockindicator TYPE P0001-SPRPS
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !number TYPE P0001-PERNR
      !objectid TYPE P0001-OBJPS
      !operation TYPE PSPAR-ACTIO
      !record TYPE string
      !recordnumber TYPE P0001-SEQNR
      !secondary_record TYPE string
      !subtype TYPE P0001-SUBTY
      !tclas TYPE PSPAR-TCLAS
      !validitybegin TYPE P0001-BEGDA
      !validityend TYPE P0001-ENDDA
      !view_identifier TYPE P0003-VIEKN
      !key TYPE BAPIPAKEY
      !return TYPE BAPIRETURN1.

  METHODS before_emplcomm_create
    CHANGING
      !communicationid TYPE BAPIP0105N-ID
      !employeenumber TYPE BAPIP0105N-EMPLOYEENO
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !subtype TYPE BAPIP0105N-SUBTYPE
      !validitybegin TYPE BAPIP0105N-VALIDBEGIN
      !validityend TYPE BAPIP0105N-VALIDEND
      !employeenumber TYPE BAPIP0105N-EMPLOYEENO
      !lockindicator TYPE BAPIP0105N-LOCKINDIC
      !objectid TYPE BAPIP0105N-OBJECTID
      !recordnumber TYPE BAPIP0105N-RECORDNR
      !return TYPE BAPIRETURN1
      !subtype TYPE BAPIP0105N-SUBTYPE
      !validitybegin TYPE BAPIP0105N-VALIDBEGIN
      !validityend TYPE BAPIP0105N-VALIDEND.
  METHODS after_emplcomm_create
    CHANGING
      !communicationid TYPE BAPIP0105N-ID
      !employeenumber TYPE BAPIP0105N-EMPLOYEENO
      !nocommit TYPE BAPI_STAND-NO_COMMIT
      !subtype TYPE BAPIP0105N-SUBTYPE
      !validitybegin TYPE BAPIP0105N-VALIDBEGIN
      !validityend TYPE BAPIP0105N-VALIDEND
      !employeenumber TYPE BAPIP0105N-EMPLOYEENO
      !lockindicator TYPE BAPIP0105N-LOCKINDIC
      !objectid TYPE BAPIP0105N-OBJECTID
      !recordnumber TYPE BAPIP0105N-RECORDNR
      !return TYPE BAPIRETURN1
      !subtype TYPE BAPIP0105N-SUBTYPE
      !validitybegin TYPE BAPIP0105N-VALIDBEGIN
      !validityend TYPE BAPIP0105N-VALIDEND.

ENDINTERFACE.
