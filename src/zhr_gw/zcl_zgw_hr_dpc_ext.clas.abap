*"* ZHR — OData V2 Data Provider (extension). Generated (phase 2).
*"* Generic dispatch: GET_ENTITYSET over read entities, EXECUTE_ACTION
*"* over write actions. Each branch instantiates the assistance class
*"* (adapter zcl_zhr_<area>) and calls its port method.
CLASS zcl_zgw_hr_dpc_ext DEFINITION
  PUBLIC INHERITING FROM /iwbep/cl_mgw_push_abs_data CREATE PUBLIC.
  PUBLIC SECTION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~get_entityset  REDEFINITION.
    METHODS /iwbep/if_mgw_appl_srv_runtime~execute_action REDEFINITION.
ENDCLASS.

CLASS zcl_zgw_hr_dpc_ext IMPLEMENTATION.

  METHOD /iwbep/if_mgw_appl_srv_runtime~get_entityset.
    DATA lo_absence TYPE REF TO zcl_zhr_absence.
    DATA lo_emp TYPE REF TO zcl_zhr_emp.
    DATA lo_org TYPE REF TO zcl_zhr_org.
    DATA lo_trip TYPE REF TO zcl_zhr_trip.
    CASE iv_entity_set_name.
      WHEN 'EmployeeSet'.
        CREATE OBJECT lo_emp.
        " assistance class: zcl_zhr_emp ; read FM: BAPI_EMPLOYEE_GETDATA
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_emp->zif_zhr_emp~employee_getdata( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'AbsenceSet'.
        CREATE OBJECT lo_absence.
        " assistance class: zcl_zhr_absence ; read FM: BAPI_ABSENCE_GETDETAIL
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_absence->zif_zhr_absence~absence_getdetail( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'TripSet'.
        CREATE OBJECT lo_trip.
        " assistance class: zcl_zhr_trip ; read FM: BAPI_TRIP_GET_DETAILS
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_trip->zif_zhr_trip~trip_get_details( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'OrgObjectSet'.
        CREATE OBJECT lo_org.
        " assistance class: zcl_zhr_org ; read FM: RH_READ_OBJECT
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_org->zif_zhr_org~rh_read_object( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
      WHEN 'OrgStructureNodeSet'.
        CREATE OBJECT lo_org.
        " assistance class: zcl_zhr_org ; read FM: RH_STRUC_GET
        " TODO bind io_tech_request_context (keys/filters/$top) -> adapter params
        " lo_org->zif_zhr_org~rh_struc_get( ... ).
        " TODO map adapter result -> copy_data_to_ref( ... et_entityset )
    ENDCASE.
  ENDMETHOD.

  METHOD /iwbep/if_mgw_appl_srv_runtime~execute_action.
    DATA lo_absence TYPE REF TO zcl_zhr_absence.
    DATA lo_emp TYPE REF TO zcl_zhr_emp.
    DATA lo_org TYPE REF TO zcl_zhr_org.
    DATA lo_trip TYPE REF TO zcl_zhr_trip.
    CASE iv_action_name.
      WHEN 'EmployeeEnqueue'.
        CREATE OBJECT lo_emp.
        " assistance class: zcl_zhr_emp ; write FM: BAPI_EMPLOYEE_ENQUEUE
        " TODO bind it_parameter -> adapter params
        " lo_emp->zif_zhr_emp~employee_enqueue( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'EmployeeDequeue'.
        CREATE OBJECT lo_emp.
        " assistance class: zcl_zhr_emp ; write FM: BAPI_EMPLOYEE_DEQUEUE
        " TODO bind it_parameter -> adapter params
        " lo_emp->zif_zhr_emp~employee_dequeue( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'InfotypeOperation'.
        CREATE OBJECT lo_emp.
        " assistance class: zcl_zhr_emp ; write FM: HR_INFOTYPE_OPERATION
        " TODO bind it_parameter -> adapter params
        " lo_emp->zif_zhr_emp~hr_infotype_operation( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'EmployeeCommCreate'.
        CREATE OBJECT lo_emp.
        " assistance class: zcl_zhr_emp ; write FM: BAPI_EMPLCOMM_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_emp->zif_zhr_emp~emplcomm_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'AbsenceCreate'.
        CREATE OBJECT lo_absence.
        " assistance class: zcl_zhr_absence ; write FM: BAPI_ABSENCE_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_absence->zif_zhr_absence~absence_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'AbsenceChange'.
        CREATE OBJECT lo_absence.
        " assistance class: zcl_zhr_absence ; write FM: BAPI_ABSENCE_CHANGE
        " TODO bind it_parameter -> adapter params
        " lo_absence->zif_zhr_absence~absence_change( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'AbsenceApprove'.
        CREATE OBJECT lo_absence.
        " assistance class: zcl_zhr_absence ; write FM: BAPI_ABSENCE_APPROVE
        " TODO bind it_parameter -> adapter params
        " lo_absence->zif_zhr_absence~absence_approve( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'AbsenceDelete'.
        CREATE OBJECT lo_absence.
        " assistance class: zcl_zhr_absence ; write FM: BAPI_ABSENCE_DELETE
        " TODO bind it_parameter -> adapter params
        " lo_absence->zif_zhr_absence~absence_delete( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'TripCreate'.
        CREATE OBJECT lo_trip.
        " assistance class: zcl_zhr_trip ; write FM: BAPI_TRIP_CREATE_FROM_DATA
        " TODO bind it_parameter -> adapter params
        " lo_trip->zif_zhr_trip~trip_create_from_data( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'TripChange'.
        CREATE OBJECT lo_trip.
        " assistance class: zcl_zhr_trip ; write FM: BAPI_TRIP_CHANGE_FROM_DATA
        " TODO bind it_parameter -> adapter params
        " lo_trip->zif_zhr_trip~trip_change_from_data( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'TripDelete'.
        CREATE OBJECT lo_trip.
        " assistance class: zcl_zhr_trip ; write FM: BAPI_TRIP_DELETE
        " TODO bind it_parameter -> adapter params
        " lo_trip->zif_zhr_trip~trip_delete( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'TripApprove'.
        CREATE OBJECT lo_trip.
        " assistance class: zcl_zhr_trip ; write FM: BAPI_TRIP_APPROVE
        " TODO bind it_parameter -> adapter params
        " lo_trip->zif_zhr_trip~trip_approve( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'OrgObjectCreate'.
        CREATE OBJECT lo_org.
        " assistance class: zcl_zhr_org ; write FM: BAPI_ORGOBJECT_CREATE
        " TODO bind it_parameter -> adapter params
        " lo_org->zif_zhr_org~orgobject_create( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
      WHEN 'OrgObjectDelete'.
        CREATE OBJECT lo_org.
        " assistance class: zcl_zhr_org ; write FM: BAPI_ORGOBJECT_DELETE
        " TODO bind it_parameter -> adapter params
        " lo_org->zif_zhr_org~orgobject_delete( ... ).
        " TODO map result -> copy_data_to_ref( ... er_data )
    ENDCASE.
  ENDMETHOD.

ENDCLASS.
