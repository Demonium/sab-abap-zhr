*"* ZHR — Organizational Management (BUS1112) port. Generated (phase 2).
*"* Each method's signature mirrors the wrapped FM interface.
INTERFACE zif_zhr_org PUBLIC.

  "! Wraps RH_READ_OBJECT.
  METHODS rh_read_object
    IMPORTING
      !begda TYPE PLOG-BEGDA OPTIONAL
      !check_stru_auth TYPE HRRHAS-AUTHY OPTIONAL
      !endda TYPE PLOG-ENDDA OPTIONAL
      !istat TYPE PLOG-ISTAT OPTIONAL
      !langu TYPE SYST-LANGU OPTIONAL
      !objid TYPE PLOG-OBJID OPTIONAL
      !ointerval TYPE HRPP0C-TEST OPTIONAL
      !otype TYPE PLOG-OTYPE
      !plvar TYPE PLOG-PLVAR
      !read_db TYPE HRPP0C-TEST OPTIONAL
      !realo TYPE OBJEC-REALO OPTIONAL
      !store TYPE HRPP0C-TEST OPTIONAL
    EXPORTING
      !display_text TYPE P1000-STEXT
      !histo TYPE PLOG-HISTO
      !obeg TYPE PLOG-BEGDA
      !oend TYPE PLOG-ENDDA
      !ostat TYPE PLOG-ISTAT
      !short TYPE P1000-SHORT
      !stext TYPE P1000-STEXT
      !tistat TYPE P1000-ISTAT
      !tlangu TYPE P1000-LANGU
    CHANGING
      !existence TYPE zif_zhr_types=>tt_hroexist
    RAISING zcx_zhr_error.

  "! Wraps RH_STRUC_GET.
  METHODS rh_struc_get
    IMPORTING
      !act_begda TYPE OBJEC-BEGDA OPTIONAL
      !act_endda TYPE OBJEC-ENDDA OPTIONAL
      !act_int_flag TYPE HRRHAS-77AW_INT OPTIONAL
      !act_objid TYPE string
      !act_otype TYPE OBJEC-OTYPE
      !act_plvar TYPE OBJEC-PLVAR OPTIONAL
      !act_tdepth TYPE HRRHAS-TDEPTH OPTIONAL
      !act_tflag TYPE HRRHAS-TFLAG OPTIONAL
      !act_vflag TYPE HRRHAS-VFLAG OPTIONAL
      !act_wegid TYPE GDSTR-WEGID
      !authority_check TYPE HRRHAS-AUTHY OPTIONAL
      !buffer_mode TYPE FLAG OPTIONAL
      !text_buffer_fill TYPE HRPP0C-TEST OPTIONAL
    EXPORTING
      !act_plvar TYPE OBJEC-PLVAR
    CHANGING
      !result_objec TYPE zif_zhr_types=>tt_objec
      !result_struc TYPE zif_zhr_types=>tt_struc
      !result_tab TYPE zif_zhr_types=>tt_swhactor
    RAISING zcx_zhr_error.

  "! Wraps BAPI_ORGOBJECT_CREATE.
  "! No introspection JSON yet — stub signature.
  METHODS orgobject_create RAISING zcx_zhr_error.

  "! Wraps BAPI_ORGOBJECT_DELETE.
  "! No introspection JSON yet — stub signature.
  METHODS orgobject_delete RAISING zcx_zhr_error.

ENDINTERFACE.
