*"* ZHR — Employee (BUS1065) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zhr_emp PUBLIC.

  "! Wraps BAPI_EMPLOYEE_GETDATA.
  METHODS employee_getdata
    IMPORTING
      !authority_check TYPE CHAR1 OPTIONAL
      !blding_no TYPE BAPIEMPLB-BLDING_NO OPTIONAL
      !costcenter TYPE BAPIEMPLB-COSTCENTER OPTIONAL
      !date TYPE BAPIEMPLB-DATE OPTIONAL
      !employee_id TYPE BAPIEMPLB-PERNO OPTIONAL
      !extension TYPE BAPIEMPLB-EXTENSION OPTIONAL
      !fstname_m TYPE BAPIEMPLB-FSTNAME_M OPTIONAL
      !fst_name_k TYPE BAPIEMPLB-FST_NAME_K OPTIONAL
      !fst_name_r TYPE BAPIEMPLB-FST_NAME_R OPTIONAL
      !jobtxt TYPE BAPIEMPLB-JOBTXT OPTIONAL
      !jobtxt_lg TYPE BAPIP0001B-JOBTXT OPTIONAL
      !lastname_m TYPE BAPIEMPLB-LASTNAME_M OPTIONAL
      !liplate_no TYPE BAPIEMPLB-LIPLATE_NO OPTIONAL
      !lst_name_k TYPE BAPIEMPLB-LST_NAME_K OPTIONAL
      !lst_name_r TYPE BAPIEMPLB-LST_NAME_R OPTIONAL
      !orgtxt TYPE BAPIEMPLB-ORGTXT OPTIONAL
      !orgtxt_lg TYPE BAPIP0001B-ORGTXT OPTIONAL
      !phone_no TYPE BAPIEMPLB-PHONE_NO OPTIONAL
      !postxt TYPE BAPIEMPLB-POSTXT OPTIONAL
      !postxt_lg TYPE BAPIP0001B-POSTXT OPTIONAL
      !readdb TYPE BAPIEMPLB-READDB OPTIONAL
      !room_no TYPE BAPIEMPLB-ROOM_NO OPTIONAL
      !userid TYPE BAPIEMPLB-USERID OPTIONAL
    EXPORTING
      !return TYPE BAPIRETURN
    CHANGING
      !archivelink TYPE zif_zhr_types=>tt_bapitoav0
      !communication TYPE zif_zhr_types=>tt_bapip0105b
      !internal_control TYPE zif_zhr_types=>tt_bapip0032b
      !org_assignment TYPE zif_zhr_types=>tt_bapip0001b
      !personal_data TYPE zif_zhr_types=>tt_bapip0002b
    RAISING zcx_zhr_error.

  "! Wraps BAPI_EMPLOYEE_ENQUEUE.
  METHODS employee_enqueue
    IMPORTING
      !number TYPE BAPIP0001-PERNR
    EXPORTING
      !return TYPE BAPIRETURN1
    RAISING zcx_zhr_error.

  "! Wraps BAPI_EMPLOYEE_DEQUEUE.
  METHODS employee_dequeue
    IMPORTING
      !number TYPE BAPIP0001-PERNR
    EXPORTING
      !return TYPE BAPIRETURN1
    RAISING zcx_zhr_error.

  "! Wraps HR_INFOTYPE_OPERATION.
  METHODS hr_infotype_operation
    IMPORTING
      !dialog_mode TYPE C OPTIONAL
      !infty TYPE PRELP-INFTY
      !lockindicator TYPE P0001-SPRPS OPTIONAL
      !nocommit TYPE BAPI_STAND-NO_COMMIT OPTIONAL
      !number TYPE P0001-PERNR
      !objectid TYPE P0001-OBJPS OPTIONAL
      !operation TYPE PSPAR-ACTIO
      !record TYPE string
      !recordnumber TYPE P0001-SEQNR OPTIONAL
      !secondary_record TYPE string OPTIONAL
      !subtype TYPE P0001-SUBTY OPTIONAL
      !tclas TYPE PSPAR-TCLAS OPTIONAL
      !validitybegin TYPE P0001-BEGDA OPTIONAL
      !validityend TYPE P0001-ENDDA OPTIONAL
      !view_identifier TYPE P0003-VIEKN OPTIONAL
    EXPORTING
      !key TYPE BAPIPAKEY
      !return TYPE BAPIRETURN1
    RAISING zcx_zhr_error.

  "! Wraps BAPI_EMPLCOMM_CREATE.
  METHODS emplcomm_create
    IMPORTING
      !communicationid TYPE BAPIP0105N-ID OPTIONAL
      !employeenumber TYPE BAPIP0105N-EMPLOYEENO
      !nocommit TYPE BAPI_STAND-NO_COMMIT OPTIONAL
      !subtype TYPE BAPIP0105N-SUBTYPE
      !validitybegin TYPE BAPIP0105N-VALIDBEGIN
      !validityend TYPE BAPIP0105N-VALIDEND
    EXPORTING
      !employeenumber TYPE BAPIP0105N-EMPLOYEENO
      !lockindicator TYPE BAPIP0105N-LOCKINDIC
      !objectid TYPE BAPIP0105N-OBJECTID
      !recordnumber TYPE BAPIP0105N-RECORDNR
      !return TYPE BAPIRETURN1
      !subtype TYPE BAPIP0105N-SUBTYPE
      !validitybegin TYPE BAPIP0105N-VALIDBEGIN
      !validityend TYPE BAPIP0105N-VALIDEND
    RAISING zcx_zhr_error.

ENDINTERFACE.
