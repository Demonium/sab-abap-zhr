*"* ZHR — Organizational Management (BUS1112) BAdI-style exit. Generated (phase 2).
*"* Implement + inject into zcl_zhr_org constructor to run custom
*"* logic before/after each FM call (enrich inputs, post-process outputs).
INTERFACE zif_zhr_org_exit PUBLIC.

  METHODS before_rh_read_object
    CHANGING
      !begda TYPE PLOG-BEGDA
      !check_stru_auth TYPE HRRHAS-AUTHY
      !endda TYPE PLOG-ENDDA
      !istat TYPE PLOG-ISTAT
      !langu TYPE SYST-LANGU
      !objid TYPE PLOG-OBJID
      !ointerval TYPE HRPP0C-TEST
      !otype TYPE PLOG-OTYPE
      !plvar TYPE PLOG-PLVAR
      !read_db TYPE HRPP0C-TEST
      !realo TYPE OBJEC-REALO
      !store TYPE HRPP0C-TEST
      !display_text TYPE P1000-STEXT
      !histo TYPE PLOG-HISTO
      !obeg TYPE PLOG-BEGDA
      !oend TYPE PLOG-ENDDA
      !ostat TYPE PLOG-ISTAT
      !short TYPE P1000-SHORT
      !stext TYPE P1000-STEXT
      !tistat TYPE P1000-ISTAT
      !tlangu TYPE P1000-LANGU
      !existence TYPE zif_zhr_types=>tt_hroexist.
  METHODS after_rh_read_object
    CHANGING
      !begda TYPE PLOG-BEGDA
      !check_stru_auth TYPE HRRHAS-AUTHY
      !endda TYPE PLOG-ENDDA
      !istat TYPE PLOG-ISTAT
      !langu TYPE SYST-LANGU
      !objid TYPE PLOG-OBJID
      !ointerval TYPE HRPP0C-TEST
      !otype TYPE PLOG-OTYPE
      !plvar TYPE PLOG-PLVAR
      !read_db TYPE HRPP0C-TEST
      !realo TYPE OBJEC-REALO
      !store TYPE HRPP0C-TEST
      !display_text TYPE P1000-STEXT
      !histo TYPE PLOG-HISTO
      !obeg TYPE PLOG-BEGDA
      !oend TYPE PLOG-ENDDA
      !ostat TYPE PLOG-ISTAT
      !short TYPE P1000-SHORT
      !stext TYPE P1000-STEXT
      !tistat TYPE P1000-ISTAT
      !tlangu TYPE P1000-LANGU
      !existence TYPE zif_zhr_types=>tt_hroexist.

  METHODS before_rh_struc_get
    CHANGING
      !act_begda TYPE OBJEC-BEGDA
      !act_endda TYPE OBJEC-ENDDA
      !act_int_flag TYPE HRRHAS-77AW_INT
      !act_objid TYPE string
      !act_otype TYPE OBJEC-OTYPE
      !act_plvar TYPE OBJEC-PLVAR
      !act_tdepth TYPE HRRHAS-TDEPTH
      !act_tflag TYPE HRRHAS-TFLAG
      !act_vflag TYPE HRRHAS-VFLAG
      !act_wegid TYPE GDSTR-WEGID
      !authority_check TYPE HRRHAS-AUTHY
      !buffer_mode TYPE FLAG
      !text_buffer_fill TYPE HRPP0C-TEST
      !act_plvar TYPE OBJEC-PLVAR
      !result_objec TYPE zif_zhr_types=>tt_objec
      !result_struc TYPE zif_zhr_types=>tt_struc
      !result_tab TYPE zif_zhr_types=>tt_swhactor.
  METHODS after_rh_struc_get
    CHANGING
      !act_begda TYPE OBJEC-BEGDA
      !act_endda TYPE OBJEC-ENDDA
      !act_int_flag TYPE HRRHAS-77AW_INT
      !act_objid TYPE string
      !act_otype TYPE OBJEC-OTYPE
      !act_plvar TYPE OBJEC-PLVAR
      !act_tdepth TYPE HRRHAS-TDEPTH
      !act_tflag TYPE HRRHAS-TFLAG
      !act_vflag TYPE HRRHAS-VFLAG
      !act_wegid TYPE GDSTR-WEGID
      !authority_check TYPE HRRHAS-AUTHY
      !buffer_mode TYPE FLAG
      !text_buffer_fill TYPE HRPP0C-TEST
      !act_plvar TYPE OBJEC-PLVAR
      !result_objec TYPE zif_zhr_types=>tt_objec
      !result_struc TYPE zif_zhr_types=>tt_struc
      !result_tab TYPE zif_zhr_types=>tt_swhactor.

  METHODS before_orgobject_create.
  METHODS after_orgobject_create.

  METHODS before_orgobject_delete.
  METHODS after_orgobject_delete.

ENDINTERFACE.
