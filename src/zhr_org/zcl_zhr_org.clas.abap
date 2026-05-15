*"* ZHR — Organizational Management (BUS1112) adapter. Generated (phase 2).
*"* Optional zif_zhr_org_exit runs before/after each FM call.
CLASS zcl_zhr_org DEFINITION PUBLIC FINAL CREATE PUBLIC.
  PUBLIC SECTION.
    INTERFACES zif_zhr_org.
    METHODS constructor
      IMPORTING !io_exit TYPE REF TO zif_zhr_org_exit OPTIONAL.
  PRIVATE SECTION.
    DATA mo_exit TYPE REF TO zif_zhr_org_exit.
ENDCLASS.

CLASS zcl_zhr_org IMPLEMENTATION.

  METHOD constructor.
    mo_exit = io_exit.
  ENDMETHOD.

  METHOD zif_zhr_org~rh_read_object.
    DATA l_begda TYPE PLOG-BEGDA.
    DATA l_check_stru_auth TYPE HRRHAS-AUTHY.
    DATA l_endda TYPE PLOG-ENDDA.
    DATA l_istat TYPE PLOG-ISTAT.
    DATA l_langu TYPE SYST-LANGU.
    DATA l_objid TYPE PLOG-OBJID.
    DATA l_ointerval TYPE HRPP0C-TEST.
    DATA l_otype TYPE PLOG-OTYPE.
    DATA l_plvar TYPE PLOG-PLVAR.
    DATA l_read_db TYPE HRPP0C-TEST.
    DATA l_realo TYPE OBJEC-REALO.
    DATA l_store TYPE HRPP0C-TEST.
    DATA l_display_text TYPE P1000-STEXT.
    DATA l_histo TYPE PLOG-HISTO.
    DATA l_obeg TYPE PLOG-BEGDA.
    DATA l_oend TYPE PLOG-ENDDA.
    DATA l_ostat TYPE PLOG-ISTAT.
    DATA l_short TYPE P1000-SHORT.
    DATA l_stext TYPE P1000-STEXT.
    DATA l_tistat TYPE P1000-ISTAT.
    DATA l_tlangu TYPE P1000-LANGU.
    DATA l_existence TYPE zif_zhr_types=>tt_hroexist.
    l_begda = begda.
    l_check_stru_auth = check_stru_auth.
    l_endda = endda.
    l_istat = istat.
    l_langu = langu.
    l_objid = objid.
    l_ointerval = ointerval.
    l_otype = otype.
    l_plvar = plvar.
    l_read_db = read_db.
    l_realo = realo.
    l_store = store.
    l_existence = existence.

    IF mo_exit IS BOUND.
      mo_exit->before_rh_read_object( CHANGING
        begda = l_begda
        check_stru_auth = l_check_stru_auth
        endda = l_endda
        istat = l_istat
        langu = l_langu
        objid = l_objid
        ointerval = l_ointerval
        otype = l_otype
        plvar = l_plvar
        read_db = l_read_db
        realo = l_realo
        store = l_store
        display_text = l_display_text
        histo = l_histo
        obeg = l_obeg
        oend = l_oend
        ostat = l_ostat
        short = l_short
        stext = l_stext
        tistat = l_tistat
        tlangu = l_tlangu
        existence = l_existence ).
    ENDIF.

    CALL FUNCTION 'RH_READ_OBJECT'
      EXPORTING
        BEGDA           = l_begda
        CHECK_STRU_AUTH = l_check_stru_auth
        ENDDA           = l_endda
        ISTAT           = l_istat
        LANGU           = l_langu
        OBJID           = l_objid
        OINTERVAL       = l_ointerval
        OTYPE           = l_otype
        PLVAR           = l_plvar
        READ_DB         = l_read_db
        REALO           = l_realo
        STORE           = l_store
      IMPORTING
        DISPLAY_TEXT = l_display_text
        HISTO        = l_histo
        OBEG         = l_obeg
        OEND         = l_oend
        OSTAT        = l_ostat
        SHORT        = l_short
        STEXT        = l_stext
        TISTAT       = l_tistat
        TLANGU       = l_tlangu
      TABLES
        EXISTENCE = l_existence
      EXCEPTIONS
        NOT_FOUND = 1
        OTHERS    = 2.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zhr_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_rh_read_object( CHANGING
        begda = l_begda
        check_stru_auth = l_check_stru_auth
        endda = l_endda
        istat = l_istat
        langu = l_langu
        objid = l_objid
        ointerval = l_ointerval
        otype = l_otype
        plvar = l_plvar
        read_db = l_read_db
        realo = l_realo
        store = l_store
        display_text = l_display_text
        histo = l_histo
        obeg = l_obeg
        oend = l_oend
        ostat = l_ostat
        short = l_short
        stext = l_stext
        tistat = l_tistat
        tlangu = l_tlangu
        existence = l_existence ).
    ENDIF.

    display_text = l_display_text.
    histo = l_histo.
    obeg = l_obeg.
    oend = l_oend.
    ostat = l_ostat.
    short = l_short.
    stext = l_stext.
    tistat = l_tistat.
    tlangu = l_tlangu.
    existence = l_existence.
  ENDMETHOD.

  METHOD zif_zhr_org~rh_struc_get.
    DATA l_act_begda TYPE OBJEC-BEGDA.
    DATA l_act_endda TYPE OBJEC-ENDDA.
    DATA l_act_int_flag TYPE HRRHAS-77AW_INT.
    DATA l_act_objid TYPE string.
    DATA l_act_otype TYPE OBJEC-OTYPE.
    DATA l_act_plvar TYPE OBJEC-PLVAR.
    DATA l_act_tdepth TYPE HRRHAS-TDEPTH.
    DATA l_act_tflag TYPE HRRHAS-TFLAG.
    DATA l_act_vflag TYPE HRRHAS-VFLAG.
    DATA l_act_wegid TYPE GDSTR-WEGID.
    DATA l_authority_check TYPE HRRHAS-AUTHY.
    DATA l_buffer_mode TYPE FLAG.
    DATA l_text_buffer_fill TYPE HRPP0C-TEST.
    DATA l_act_plvar TYPE OBJEC-PLVAR.
    DATA l_result_objec TYPE zif_zhr_types=>tt_objec.
    DATA l_result_struc TYPE zif_zhr_types=>tt_struc.
    DATA l_result_tab TYPE zif_zhr_types=>tt_swhactor.
    l_act_begda = act_begda.
    l_act_endda = act_endda.
    l_act_int_flag = act_int_flag.
    l_act_objid = act_objid.
    l_act_otype = act_otype.
    l_act_plvar = act_plvar.
    l_act_tdepth = act_tdepth.
    l_act_tflag = act_tflag.
    l_act_vflag = act_vflag.
    l_act_wegid = act_wegid.
    l_authority_check = authority_check.
    l_buffer_mode = buffer_mode.
    l_text_buffer_fill = text_buffer_fill.
    l_result_objec = result_objec.
    l_result_struc = result_struc.
    l_result_tab = result_tab.

    IF mo_exit IS BOUND.
      mo_exit->before_rh_struc_get( CHANGING
        act_begda = l_act_begda
        act_endda = l_act_endda
        act_int_flag = l_act_int_flag
        act_objid = l_act_objid
        act_otype = l_act_otype
        act_plvar = l_act_plvar
        act_tdepth = l_act_tdepth
        act_tflag = l_act_tflag
        act_vflag = l_act_vflag
        act_wegid = l_act_wegid
        authority_check = l_authority_check
        buffer_mode = l_buffer_mode
        text_buffer_fill = l_text_buffer_fill
        act_plvar = l_act_plvar
        result_objec = l_result_objec
        result_struc = l_result_struc
        result_tab = l_result_tab ).
    ENDIF.

    CALL FUNCTION 'RH_STRUC_GET'
      EXPORTING
        ACT_BEGDA        = l_act_begda
        ACT_ENDDA        = l_act_endda
        ACT_INT_FLAG     = l_act_int_flag
        ACT_OBJID        = l_act_objid
        ACT_OTYPE        = l_act_otype
        ACT_PLVAR        = l_act_plvar
        ACT_TDEPTH       = l_act_tdepth
        ACT_TFLAG        = l_act_tflag
        ACT_VFLAG        = l_act_vflag
        ACT_WEGID        = l_act_wegid
        AUTHORITY_CHECK  = l_authority_check
        BUFFER_MODE      = l_buffer_mode
        TEXT_BUFFER_FILL = l_text_buffer_fill
      IMPORTING
        ACT_PLVAR = l_act_plvar
      TABLES
        RESULT_OBJEC = l_result_objec
        RESULT_STRUC = l_result_struc
        RESULT_TAB   = l_result_tab
      EXCEPTIONS
        NO_ENTRY_FOUND = 1
        NO_PLVAR_FOUND = 2
        OTHERS         = 3.
    IF sy-subrc <> 0.
      RAISE EXCEPTION NEW zcx_zhr_error( ).
    ENDIF.

    IF mo_exit IS BOUND.
      mo_exit->after_rh_struc_get( CHANGING
        act_begda = l_act_begda
        act_endda = l_act_endda
        act_int_flag = l_act_int_flag
        act_objid = l_act_objid
        act_otype = l_act_otype
        act_plvar = l_act_plvar
        act_tdepth = l_act_tdepth
        act_tflag = l_act_tflag
        act_vflag = l_act_vflag
        act_wegid = l_act_wegid
        authority_check = l_authority_check
        buffer_mode = l_buffer_mode
        text_buffer_fill = l_text_buffer_fill
        act_plvar = l_act_plvar
        result_objec = l_result_objec
        result_struc = l_result_struc
        result_tab = l_result_tab ).
    ENDIF.

    act_plvar = l_act_plvar.
    result_objec = l_result_objec.
    result_struc = l_result_struc.
    result_tab = l_result_tab.
  ENDMETHOD.

  METHOD zif_zhr_org~orgobject_create.
    " BAPI_ORGOBJECT_CREATE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zhr_error( ).
  ENDMETHOD.

  METHOD zif_zhr_org~orgobject_delete.
    " BAPI_ORGOBJECT_DELETE: no introspection JSON — run phase 1 then regenerate.
    RAISE EXCEPTION NEW zcx_zhr_error( ).
  ENDMETHOD.

ENDCLASS.
