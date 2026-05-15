*"* ZHR — OData V2 Model Provider (extension). Generated (phase 2).
*"* EntityTypes <- read FMs, FunctionImports <- write FMs.
CLASS zcl_zgw_hr_mpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_model CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS define REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_hr_mpc_ext IMPLEMENTATION.
  METHOD define.
    DATA lo_entity TYPE REF TO /iwbep/if_mgw_odata_entity_typ.
    DATA lo_prop   TYPE REF TO /iwbep/if_mgw_odata_property.
    DATA lo_action TYPE REF TO /iwbep/if_mgw_odata_action.

    " --- EntityType Employee ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Employee' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Type' iv_abap_fieldname = 'TYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Code' iv_abap_fieldname = 'CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Message' iv_abap_fieldname = 'MESSAGE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogNo' iv_abap_fieldname = 'LOG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'LogMsgNo' iv_abap_fieldname = 'LOG_MSG_NO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV1' iv_abap_fieldname = 'MESSAGE_V1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV2' iv_abap_fieldname = 'MESSAGE_V2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV3' iv_abap_fieldname = 'MESSAGE_V3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'MessageV4' iv_abap_fieldname = 'MESSAGE_V4' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'EmployeeSet' iv_entity_type_name = 'Employee' ).

    " --- EntityType Absence ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Absence' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pernr' iv_abap_fieldname = 'PERNR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Infty' iv_abap_fieldname = 'INFTY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subty' iv_abap_fieldname = 'SUBTY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Objps' iv_abap_fieldname = 'OBJPS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Sprps' iv_abap_fieldname = 'SPRPS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Endda' iv_abap_fieldname = 'ENDDA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Begda' iv_abap_fieldname = 'BEGDA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Seqnr' iv_abap_fieldname = 'SEQNR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Aedtm' iv_abap_fieldname = 'AEDTM' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Uname' iv_abap_fieldname = 'UNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Histo' iv_abap_fieldname = 'HISTO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Itxex' iv_abap_fieldname = 'ITXEX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Refex' iv_abap_fieldname = 'REFEX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ordex' iv_abap_fieldname = 'ORDEX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Itbld' iv_abap_fieldname = 'ITBLD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Preas' iv_abap_fieldname = 'PREAS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Flag1' iv_abap_fieldname = 'FLAG1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Flag2' iv_abap_fieldname = 'FLAG2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Flag3' iv_abap_fieldname = 'FLAG3' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Flag4' iv_abap_fieldname = 'FLAG4' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Rese1' iv_abap_fieldname = 'RESE1' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Rese2' iv_abap_fieldname = 'RESE2' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Beguz' iv_abap_fieldname = 'BEGUZ' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Enduz' iv_abap_fieldname = 'ENDUZ' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Vtken' iv_abap_fieldname = 'VTKEN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Awart' iv_abap_fieldname = 'AWART' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Abwtg' iv_abap_fieldname = 'ABWTG' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Stdaz' iv_abap_fieldname = 'STDAZ' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Abrtg' iv_abap_fieldname = 'ABRTG' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Abrst' iv_abap_fieldname = 'ABRST' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Anrtg' iv_abap_fieldname = 'ANRTG' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Lfzed' iv_abap_fieldname = 'LFZED' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Krged' iv_abap_fieldname = 'KRGED' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Kbbeg' iv_abap_fieldname = 'KBBEG' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Rmdda' iv_abap_fieldname = 'RMDDA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Kenn1' iv_abap_fieldname = 'KENN1' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Kenn2' iv_abap_fieldname = 'KENN2' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Kaltg' iv_abap_fieldname = 'KALTG' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Urman' iv_abap_fieldname = 'URMAN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Begva' iv_abap_fieldname = 'BEGVA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Bwgrl' iv_abap_fieldname = 'BWGRL' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Aufkz' iv_abap_fieldname = 'AUFKZ' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Trfgr' iv_abap_fieldname = 'TRFGR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Trfst' iv_abap_fieldname = 'TRFST' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prakn' iv_abap_fieldname = 'PRAKN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Prakz' iv_abap_fieldname = 'PRAKZ' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Otype' iv_abap_fieldname = 'OTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Plans' iv_abap_fieldname = 'PLANS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Mldda' iv_abap_fieldname = 'MLDDA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Mlduz' iv_abap_fieldname = 'MLDUZ' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Rmduz' iv_abap_fieldname = 'RMDUZ' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Vorgs' iv_abap_fieldname = 'VORGS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Umskd' iv_abap_fieldname = 'UMSKD' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Umsch' iv_abap_fieldname = 'UMSCH' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Refnr' iv_abap_fieldname = 'REFNR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Unfal' iv_abap_fieldname = 'UNFAL' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Stkrv' iv_abap_fieldname = 'STKRV' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Stund' iv_abap_fieldname = 'STUND' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Psarb' iv_abap_fieldname = 'PSARB' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ainft' iv_abap_fieldname = 'AINFT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Gener' iv_abap_fieldname = 'GENER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Hrsif' iv_abap_fieldname = 'HRSIF' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Alldf' iv_abap_fieldname = 'ALLDF' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Waers' iv_abap_fieldname = 'WAERS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Logsys' iv_abap_fieldname = 'LOGSYS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Awtyp' iv_abap_fieldname = 'AWTYP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Awref' iv_abap_fieldname = 'AWREF' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Aworg' iv_abap_fieldname = 'AWORG' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Nameofawart' iv_abap_fieldname = 'NAMEOFAWART' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'AbsenceSet' iv_entity_type_name = 'Absence' ).

    " --- EntityType Trip ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'Trip' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DepDate' iv_abap_fieldname = 'DEP_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'DepTime' iv_abap_fieldname = 'DEP_TIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ArrDate' iv_abap_fieldname = 'ARR_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ArrTime' iv_abap_fieldname = 'ARR_TIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Customer' iv_abap_fieldname = 'CUSTOMER' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Location' iv_abap_fieldname = 'LOCATION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Country' iv_abap_fieldname = 'COUNTRY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Region' iv_abap_fieldname = 'REGION' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OutDate' iv_abap_fieldname = 'OUT_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'OutTime' iv_abap_fieldname = 'OUT_TIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RetDate' iv_abap_fieldname = 'RET_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RetTime' iv_abap_fieldname = 'RET_TIME' ).
    lo_prop->set_type_edm_time( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RetCoun' iv_abap_fieldname = 'RET_COUN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RetRgio' iv_abap_fieldname = 'RET_RGIO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'RetTtcs' iv_abap_fieldname = 'RET_TTCS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TSchema' iv_abap_fieldname = 'T_SCHEMA' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TtComsp' iv_abap_fieldname = 'TT_COMSP' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TtStatu' iv_abap_fieldname = 'TT_STATU' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TActype' iv_abap_fieldname = 'T_ACTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PdMeals' iv_abap_fieldname = 'PD_MEALS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'PdAccom' iv_abap_fieldname = 'PD_ACCOM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'NoNight' iv_abap_fieldname = 'NO_NIGHT' ).
    lo_prop->set_type_edm_decimal( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Pstlz' iv_abap_fieldname = 'PSTLZ' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ort01' iv_abap_fieldname = 'ORT01' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Stras' iv_abap_fieldname = 'STRAS' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'State' iv_abap_fieldname = 'STATE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Request' iv_abap_fieldname = 'REQUEST' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TravelPlan' iv_abap_fieldname = 'TRAVEL_PLAN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Expenses' iv_abap_fieldname = 'EXPENSES' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Ort02' iv_abap_fieldname = 'ORT02' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'CityCode' iv_abap_fieldname = 'CITY_CODE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxPerDiem' iv_abap_fieldname = 'TAX_PER_DIEM' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxPdMan' iv_abap_fieldname = 'TAX_PD_MAN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'TaxOvMan' iv_abap_fieldname = 'TAX_OV_MAN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'ExchangeDate' iv_abap_fieldname = 'EXCHANGE_DATE' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Rounding' iv_abap_fieldname = 'ROUNDING' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'TripSet' iv_entity_type_name = 'Trip' ).

    " --- EntityType OrgObject ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'OrgObject' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Mandt' iv_abap_fieldname = 'MANDT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Plvar' iv_abap_fieldname = 'PLVAR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Otype' iv_abap_fieldname = 'OTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Objid' iv_abap_fieldname = 'OBJID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Infty' iv_abap_fieldname = 'INFTY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Subty' iv_abap_fieldname = 'SUBTY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Istat' iv_abap_fieldname = 'ISTAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Priox' iv_abap_fieldname = 'PRIOX' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Begda' iv_abap_fieldname = 'BEGDA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Endda' iv_abap_fieldname = 'ENDDA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Langu' iv_abap_fieldname = 'LANGU' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Dummy' iv_abap_fieldname = 'DUMMY' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Seqnr' iv_abap_fieldname = 'SEQNR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Aedtm' iv_abap_fieldname = 'AEDTM' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Uname' iv_abap_fieldname = 'UNAME' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Reasn' iv_abap_fieldname = 'REASN' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Histo' iv_abap_fieldname = 'HISTO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Itxnr' iv_abap_fieldname = 'ITXNR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Short' iv_abap_fieldname = 'SHORT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Stext' iv_abap_fieldname = 'STEXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Gdate' iv_abap_fieldname = 'GDATE' ).
    lo_prop->set_type_edm_datetime( ).
    model->create_entity_set( iv_entity_set_name = 'OrgObjectSet' iv_entity_type_name = 'OrgObject' ).

    " --- EntityType OrgStructureNode ---
    lo_entity = model->create_entity_type( iv_entity_type_name = 'OrgStructureNode' ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Plvar' iv_abap_fieldname = 'PLVAR' ).
    lo_prop->set_type_edm_string( ).
    lo_prop->set_is_key( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Otype' iv_abap_fieldname = 'OTYPE' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Objid' iv_abap_fieldname = 'OBJID' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Begda' iv_abap_fieldname = 'BEGDA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Endda' iv_abap_fieldname = 'ENDDA' ).
    lo_prop->set_type_edm_datetime( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Istat' iv_abap_fieldname = 'ISTAT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Histo' iv_abap_fieldname = 'HISTO' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Short' iv_abap_fieldname = 'SHORT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Stext' iv_abap_fieldname = 'STEXT' ).
    lo_prop->set_type_edm_string( ).
    lo_prop = lo_entity->create_property( iv_property_name = 'Realo' iv_abap_fieldname = 'REALO' ).
    lo_prop->set_type_edm_string( ).
    model->create_entity_set( iv_entity_set_name = 'OrgStructureNodeSet' iv_entity_type_name = 'OrgStructureNode' ).

    " --- FunctionImport EmployeeEnqueue (BAPI_EMPLOYEE_ENQUEUE) ---
    lo_action = model->create_action( iv_action_name = 'EmployeeEnqueue' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Number' iv_abap_fieldname = 'NUMBER' )->set_type_edm_string( ).

    " --- FunctionImport EmployeeDequeue (BAPI_EMPLOYEE_DEQUEUE) ---
    lo_action = model->create_action( iv_action_name = 'EmployeeDequeue' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Number' iv_abap_fieldname = 'NUMBER' )->set_type_edm_string( ).

    " --- FunctionImport InfotypeOperation (HR_INFOTYPE_OPERATION) ---
    lo_action = model->create_action( iv_action_name = 'InfotypeOperation' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'DialogMode' iv_abap_fieldname = 'DIALOG_MODE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Infty' iv_abap_fieldname = 'INFTY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Lockindicator' iv_abap_fieldname = 'LOCKINDICATOR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Nocommit' iv_abap_fieldname = 'NOCOMMIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Number' iv_abap_fieldname = 'NUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Objectid' iv_abap_fieldname = 'OBJECTID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Operation' iv_abap_fieldname = 'OPERATION' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Record' iv_abap_fieldname = 'RECORD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Recordnumber' iv_abap_fieldname = 'RECORDNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'SecondaryRecord' iv_abap_fieldname = 'SECONDARY_RECORD' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Subtype' iv_abap_fieldname = 'SUBTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Tclas' iv_abap_fieldname = 'TCLAS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validitybegin' iv_abap_fieldname = 'VALIDITYBEGIN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validityend' iv_abap_fieldname = 'VALIDITYEND' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ViewIdentifier' iv_abap_fieldname = 'VIEW_IDENTIFIER' )->set_type_edm_string( ).

    " --- FunctionImport EmployeeCommCreate (BAPI_EMPLCOMM_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'EmployeeCommCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Communicationid' iv_abap_fieldname = 'COMMUNICATIONID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Employeenumber' iv_abap_fieldname = 'EMPLOYEENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Nocommit' iv_abap_fieldname = 'NOCOMMIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Subtype' iv_abap_fieldname = 'SUBTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validitybegin' iv_abap_fieldname = 'VALIDITYBEGIN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validityend' iv_abap_fieldname = 'VALIDITYEND' )->set_type_edm_string( ).

    " --- FunctionImport AbsenceCreate (BAPI_ABSENCE_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'AbsenceCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Absencehours' iv_abap_fieldname = 'ABSENCEHOURS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Absencetype' iv_abap_fieldname = 'ABSENCETYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Employeenumber' iv_abap_fieldname = 'EMPLOYEENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'End' iv_abap_fieldname = 'END' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Nocommit' iv_abap_fieldname = 'NOCOMMIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Start' iv_abap_fieldname = 'START' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validitybegin' iv_abap_fieldname = 'VALIDITYBEGIN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validityend' iv_abap_fieldname = 'VALIDITYEND' )->set_type_edm_string( ).

    " --- FunctionImport AbsenceChange (BAPI_ABSENCE_CHANGE) ---
    lo_action = model->create_action( iv_action_name = 'AbsenceChange' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Absencehours' iv_abap_fieldname = 'ABSENCEHOURS' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Employeenumber' iv_abap_fieldname = 'EMPLOYEENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'End' iv_abap_fieldname = 'END' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Lockindicator' iv_abap_fieldname = 'LOCKINDICATOR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Nocommit' iv_abap_fieldname = 'NOCOMMIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Objectid' iv_abap_fieldname = 'OBJECTID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Recordnumber' iv_abap_fieldname = 'RECORDNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Start' iv_abap_fieldname = 'START' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Subtype' iv_abap_fieldname = 'SUBTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validitybegin' iv_abap_fieldname = 'VALIDITYBEGIN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validityend' iv_abap_fieldname = 'VALIDITYEND' )->set_type_edm_string( ).

    " --- FunctionImport AbsenceApprove (BAPI_ABSENCE_APPROVE) ---
    lo_action = model->create_action( iv_action_name = 'AbsenceApprove' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Employeenumber' iv_abap_fieldname = 'EMPLOYEENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Lockindicator' iv_abap_fieldname = 'LOCKINDICATOR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Nocommit' iv_abap_fieldname = 'NOCOMMIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Objectid' iv_abap_fieldname = 'OBJECTID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Recordnumber' iv_abap_fieldname = 'RECORDNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Subtype' iv_abap_fieldname = 'SUBTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validitybegin' iv_abap_fieldname = 'VALIDITYBEGIN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validityend' iv_abap_fieldname = 'VALIDITYEND' )->set_type_edm_string( ).

    " --- FunctionImport AbsenceDelete (BAPI_ABSENCE_DELETE) ---
    lo_action = model->create_action( iv_action_name = 'AbsenceDelete' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Employeenumber' iv_abap_fieldname = 'EMPLOYEENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Lockindicator' iv_abap_fieldname = 'LOCKINDICATOR' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Nocommit' iv_abap_fieldname = 'NOCOMMIT' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Objectid' iv_abap_fieldname = 'OBJECTID' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Recordnumber' iv_abap_fieldname = 'RECORDNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Subtype' iv_abap_fieldname = 'SUBTYPE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validitybegin' iv_abap_fieldname = 'VALIDITYBEGIN' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Validityend' iv_abap_fieldname = 'VALIDITYEND' )->set_type_edm_string( ).

    " --- FunctionImport TripCreate (BAPI_TRIP_CREATE_FROM_DATA) ---
    lo_action = model->create_action( iv_action_name = 'TripCreate' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'BatchInputOnly' iv_abap_fieldname = 'BATCH_INPUT_ONLY' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'BatchSessionName' iv_abap_fieldname = 'BATCH_SESSION_NAME' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Change' iv_abap_fieldname = 'CHANGE' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Employeenumber' iv_abap_fieldname = 'EMPLOYEENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Framedata' iv_abap_fieldname = 'FRAMEDATA' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Status' iv_abap_fieldname = 'STATUS' )->set_type_edm_string( ).

    " --- FunctionImport TripChange (BAPI_TRIP_CHANGE_FROM_DATA) ---
    lo_action = model->create_action( iv_action_name = 'TripChange' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport TripDelete (BAPI_TRIP_DELETE) ---
    lo_action = model->create_action( iv_action_name = 'TripDelete' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Employeenumber' iv_abap_fieldname = 'EMPLOYEENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'ShowDialog' iv_abap_fieldname = 'SHOW_DIALOG' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Tripnumber' iv_abap_fieldname = 'TRIPNUMBER' )->set_type_edm_string( ).

    " --- FunctionImport TripApprove (BAPI_TRIP_APPROVE) ---
    lo_action = model->create_action( iv_action_name = 'TripApprove' ).
    lo_action->set_http_method( 'POST' ).
    lo_action->create_input_parameter( iv_parameter_name = 'Employeenumber' iv_abap_fieldname = 'EMPLOYEENUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Periodnumber' iv_abap_fieldname = 'PERIODNUMBER' )->set_type_edm_string( ).
    lo_action->create_input_parameter( iv_parameter_name = 'Tripnumber' iv_abap_fieldname = 'TRIPNUMBER' )->set_type_edm_string( ).

    " --- FunctionImport OrgObjectCreate (BAPI_ORGOBJECT_CREATE) ---
    lo_action = model->create_action( iv_action_name = 'OrgObjectCreate' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

    " --- FunctionImport OrgObjectDelete (BAPI_ORGOBJECT_DELETE) ---
    lo_action = model->create_action( iv_action_name = 'OrgObjectDelete' ).
    lo_action->set_http_method( 'POST' ).
    " TODO no introspection JSON — add input parameters after phase 1

  ENDMETHOD.
ENDCLASS.
