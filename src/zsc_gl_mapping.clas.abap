"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>YY1_GL_MAPPING_CDS</em>
CLASS zsc_gl_mapping DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Types for "OData Primitive Types"</p>
      BEGIN OF tys_types_for_prim_types,
        "! Used for primitive type ACTIVE
        active                     TYPE abap_bool,
        "! Used for primitive type BCTYPE
        bctype                     TYPE c LENGTH 20,
        "! Used for primitive type BUDGET_CATEGORY
        budget_category            TYPE c LENGTH 4,
        "! Used for primitive type BUDGET_CATEGORY_DESCRIPTIO
        budget_category_descriptio TYPE c LENGTH 40,
        "! Used for primitive type GLACCOUNT_BUKRS
        glaccount_bukrs            TYPE c LENGTH 4,
        "! Used for primitive type GLACCOUNT_SAKNR
        glaccount_saknr            TYPE c LENGTH 10,
        "! Used for primitive type GRANT_ID
        grant_id                   TYPE c LENGTH 20,
        "! Used for primitive type PROJECT_ID
        project_id                 TYPE c LENGTH 20,
        "! Used for primitive type RCUHFLAG
        rcuhflag                   TYPE c LENGTH 2,
        "! Used for primitive type SAP_DESCRIPTION
        sap_description            TYPE c LENGTH 80,
        "! Used for primitive type SAP_DESCRIPTION_2
        sap_description_2          TYPE c LENGTH 80,
        "! Used for primitive type SPONSORED_CLASS
        sponsored_class            TYPE c LENGTH 20,
        "! Used for primitive type SPONSORED_CLASS_2
        sponsored_class_2          TYPE c LENGTH 20,
      END OF tys_types_for_prim_types.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function YY1_GL_MAPPINGSap_upsert</p>
      "! <em>with the internal name</em> YY_1_GL_MAPPINGSAP_UPSERT
      BEGIN OF tys_parameters_1,
        "! RCUHFlag
        rcuhflag                   TYPE c LENGTH 2,
        "! BCType
        bctype                     TYPE c LENGTH 20,
        "! GrantID
        grant_id                   TYPE c LENGTH 20,
        "! BudgetCategory
        budget_category            TYPE c LENGTH 4,
        "! BudgetCategoryDescription
        budget_category_descriptio TYPE c LENGTH 40,
        "! SponsoredClass
        sponsored_class            TYPE c LENGTH 20,
        "! GLAccount_BUKRS
        glaccount_bukrs            TYPE c LENGTH 4,
        "! GLAccount_SAKNR
        glaccount_saknr            TYPE c LENGTH 10,
        "! Active
        active                     TYPE abap_bool,
      END OF tys_parameters_1,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_1</p>
      tyt_parameters_1 TYPE STANDARD TABLE OF tys_parameters_1 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function YY1_GRANTVALUEHELPSap_upsert</p>
      "! <em>with the internal name</em> YY_1_GRANTVALUEHELPSAP_UPS
      BEGIN OF tys_parameters_2,
        "! ProjectID
        project_id      TYPE c LENGTH 20,
        "! SAP_Description
        sap_description TYPE c LENGTH 80,
      END OF tys_parameters_2,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_2</p>
      tyt_parameters_2 TYPE STANDARD TABLE OF tys_parameters_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function YY1_YY_SPONSORED_CLASSSap_upsert</p>
      "! <em>with the internal name</em> YY_1_YY_SPONSORED_CLASSSAP
      BEGIN OF tys_parameters_3,
        "! SponsoredClass
        sponsored_class TYPE c LENGTH 20,
        "! SAP_Description
        sap_description TYPE c LENGTH 80,
      END OF tys_parameters_3,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_3</p>
      tyt_parameters_3 TYPE STANDARD TABLE OF tys_parameters_3 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">I_GLAccountStdVHType</p>
      BEGIN OF tys_i_glaccount_std_vhtype,
        "! <em>Key property</em> GLAccount
        glaccount                  TYPE c LENGTH 10,
        "! GLAccount_Text
        glaccount_text             TYPE c LENGTH 20,
        "! <em>Key property</em> CompanyCode
        company_code               TYPE c LENGTH 4,
        "! GLAccountExternal
        glaccount_external         TYPE c LENGTH 10,
        "! AlternativeGLAccount
        alternative_glaccount      TYPE c LENGTH 10,
        "! ChartOfAccounts
        chart_of_accounts          TYPE c LENGTH 4,
        "! GLAccountGroup
        glaccount_group            TYPE c LENGTH 4,
        "! GLAccountType
        glaccount_type             TYPE c LENGTH 1,
        "! ReconciliationAccountType
        reconciliation_account_typ TYPE c LENGTH 1,
      END OF tys_i_glaccount_std_vhtype,
      "! <p class="shorttext synchronized">List of I_GLAccountStdVHType</p>
      tyt_i_glaccount_std_vhtype TYPE STANDARD TABLE OF tys_i_glaccount_std_vhtype WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">I_Scbo_ILM_Status_TextType</p>
      BEGIN OF tys_i_scbo_ilm_status_text_typ,
        "! <em>Key property</em> language
        language    TYPE c LENGTH 2,
        "! <em>Key property</em> code
        code        TYPE c LENGTH 10,
        "! description
        description TYPE c LENGTH 60,
      END OF tys_i_scbo_ilm_status_text_typ,
      "! <p class="shorttext synchronized">List of I_Scbo_ILM_Status_TextType</p>
      tyt_i_scbo_ilm_status_text_typ TYPE STANDARD TABLE OF tys_i_scbo_ilm_status_text_typ WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">P_Scbo_UserType</p>
      BEGIN OF tys_p_scbo_user_type,
        "! <em>Key property</em> name
        name        TYPE c LENGTH 12,
        "! description
        description TYPE c LENGTH 80,
      END OF tys_p_scbo_user_type,
      "! <p class="shorttext synchronized">List of P_Scbo_UserType</p>
      tyt_p_scbo_user_type TYPE STANDARD TABLE OF tys_p_scbo_user_type WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">YY1_BCTYPEType</p>
      BEGIN OF tys_yy_1_bctypetype,
        "! <em>Key property</em> Code
        code        TYPE c LENGTH 20,
        "! Description
        description TYPE c LENGTH 60,
      END OF tys_yy_1_bctypetype,
      "! <p class="shorttext synchronized">List of YY1_BCTYPEType</p>
      tyt_yy_1_bctypetype TYPE STANDARD TABLE OF tys_yy_1_bctypetype WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">YY1_GL_MAPPINGType</p>
      BEGIN OF tys_yy_1_gl_mappingtype,
        "! <em>Key property</em> SAP_UUID
        sap_uuid                   TYPE sysuuid_x16,
        "! RCUHFlag
        rcuhflag                   TYPE c LENGTH 2,
        "! RCUHFlag_Text
        rcuhflag_text              TYPE c LENGTH 60,
        "! BCType
        bctype                     TYPE c LENGTH 20,
        "! BCType_Text
        bctype_text                TYPE c LENGTH 60,
        "! GrantID
        grant_id                   TYPE c LENGTH 20,
        "! GrantID_Text
        grant_id_text              TYPE c LENGTH 80,
        "! BudgetCategory
        budget_category            TYPE c LENGTH 4,
        "! BudgetCategoryDescription
        budget_category_descriptio TYPE c LENGTH 40,
        "! SponsoredClass
        sponsored_class            TYPE c LENGTH 20,
        "! SponsoredClass_Text
        sponsored_class_text       TYPE c LENGTH 80,
        "! GLAccount_BUKRS
        glaccount_bukrs            TYPE c LENGTH 4,
        "! GLAccount_SAKNR
        glaccount_saknr            TYPE c LENGTH 10,
        "! Active
        active                     TYPE abap_bool,
        "! SAP_CreatedDateTime
        sap_created_date_time      TYPE timestampl,
        "! SAP_CreatedByUser
        sap_created_by_user        TYPE c LENGTH 12,
        "! SAP_CreatedByUser_Text
        sap_created_by_user_text   TYPE c LENGTH 80,
        "! SAP_LastChangedDateTime
        sap_last_changed_date_time TYPE timestampl,
        "! SAP_LastChangedByUser
        sap_last_changed_by_user   TYPE c LENGTH 12,
        "! SAP_LastChangedByUser_Text
        sap_last_changed_by_user_t TYPE c LENGTH 80,
        "! SAP_LifecycleStatus
        sap_lifecycle_status       TYPE c LENGTH 1,
        "! SAP_LifecycleStatus_Text
        sap_lifecycle_status_text  TYPE c LENGTH 60,
        "! UniqueID
        unique_id                  TYPE c LENGTH 40,
      END OF tys_yy_1_gl_mappingtype,
      "! <p class="shorttext synchronized">List of YY1_GL_MAPPINGType</p>
      tyt_yy_1_gl_mappingtype TYPE STANDARD TABLE OF tys_yy_1_gl_mappingtype WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">YY1_GRANTVALUEHELPType</p>
      BEGIN OF tys_yy_1_grantvaluehelptype,
        "! <em>Key property</em> SAP_UUID
        sap_uuid                   TYPE sysuuid_x16,
        "! ProjectID
        project_id                 TYPE c LENGTH 20,
        "! SAP_Description
        sap_description            TYPE c LENGTH 80,
        "! SAP_CreatedDateTime
        sap_created_date_time      TYPE timestampl,
        "! SAP_CreatedByUser
        sap_created_by_user        TYPE c LENGTH 12,
        "! SAP_CreatedByUser_Text
        sap_created_by_user_text   TYPE c LENGTH 80,
        "! SAP_LastChangedDateTime
        sap_last_changed_date_time TYPE timestampl,
        "! SAP_LastChangedByUser
        sap_last_changed_by_user   TYPE c LENGTH 12,
        "! SAP_LastChangedByUser_Text
        sap_last_changed_by_user_t TYPE c LENGTH 80,
      END OF tys_yy_1_grantvaluehelptype,
      "! <p class="shorttext synchronized">List of YY1_GRANTVALUEHELPType</p>
      tyt_yy_1_grantvaluehelptype TYPE STANDARD TABLE OF tys_yy_1_grantvaluehelptype WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">YY1_RUCHCODELISTType</p>
      BEGIN OF tys_yy_1_ruchcodelisttype,
        "! <em>Key property</em> Code
        code        TYPE c LENGTH 2,
        "! Description
        description TYPE c LENGTH 60,
      END OF tys_yy_1_ruchcodelisttype,
      "! <p class="shorttext synchronized">List of YY1_RUCHCODELISTType</p>
      tyt_yy_1_ruchcodelisttype TYPE STANDARD TABLE OF tys_yy_1_ruchcodelisttype WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">YY1_VH_GRANTVALUEHELPType</p>
      BEGIN OF tys_yy_1_vh_grantvaluehelptype,
        "! <em>Key property</em> ProjectID
        project_id                 TYPE c LENGTH 20,
        "! SAP_Description
        sap_description            TYPE c LENGTH 80,
        "! SAP_CreatedDateTime
        sap_created_date_time      TYPE timestampl,
        "! SAP_CreatedByUser
        sap_created_by_user        TYPE c LENGTH 12,
        "! SAP_LastChangedDateTime
        sap_last_changed_date_time TYPE timestampl,
        "! sap_uuid
        sap_uuid                   TYPE sysuuid_x16,
      END OF tys_yy_1_vh_grantvaluehelptype,
      "! <p class="shorttext synchronized">List of YY1_VH_GRANTVALUEHELPType</p>
      tyt_yy_1_vh_grantvaluehelptype TYPE STANDARD TABLE OF tys_yy_1_vh_grantvaluehelptype WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">YY1_VH_YY_SPONSORED_CLASSType</p>
      BEGIN OF tys_yy_1_vh_yy_sponsored_cla_2,
        "! <em>Key property</em> SponsoredClass
        sponsored_class            TYPE c LENGTH 20,
        "! SAP_Description
        sap_description            TYPE c LENGTH 80,
        "! SAP_CreatedDateTime
        sap_created_date_time      TYPE timestampl,
        "! SAP_CreatedByUser
        sap_created_by_user        TYPE c LENGTH 12,
        "! SAP_LastChangedDateTime
        sap_last_changed_date_time TYPE timestampl,
        "! sap_uuid
        sap_uuid                   TYPE sysuuid_x16,
      END OF tys_yy_1_vh_yy_sponsored_cla_2,
      "! <p class="shorttext synchronized">List of YY1_VH_YY_SPONSORED_CLASSType</p>
      tyt_yy_1_vh_yy_sponsored_cla_2 TYPE STANDARD TABLE OF tys_yy_1_vh_yy_sponsored_cla_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">YY1_YY_SPONSORED_CLASSType</p>
      BEGIN OF tys_yy_1_yy_sponsored_classtyp,
        "! <em>Key property</em> SAP_UUID
        sap_uuid                   TYPE sysuuid_x16,
        "! SponsoredClass
        sponsored_class            TYPE c LENGTH 20,
        "! SAP_Description
        sap_description            TYPE c LENGTH 80,
        "! SAP_CreatedDateTime
        sap_created_date_time      TYPE timestampl,
        "! SAP_CreatedByUser
        sap_created_by_user        TYPE c LENGTH 12,
        "! SAP_CreatedByUser_Text
        sap_created_by_user_text   TYPE c LENGTH 80,
        "! SAP_LastChangedDateTime
        sap_last_changed_date_time TYPE timestampl,
        "! SAP_LastChangedByUser
        sap_last_changed_by_user   TYPE c LENGTH 12,
        "! SAP_LastChangedByUser_Text
        sap_last_changed_by_user_t TYPE c LENGTH 80,
      END OF tys_yy_1_yy_sponsored_classtyp,
      "! <p class="shorttext synchronized">List of YY1_YY_SPONSORED_CLASSType</p>
      tyt_yy_1_yy_sponsored_classtyp TYPE STANDARD TABLE OF tys_yy_1_yy_sponsored_classtyp WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! I_GLAccountStdVH
        "! <br/> Collection of type 'I_GLAccountStdVHType'
        i_glaccount_std_vh         TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'I_GLACCOUNT_STD_VH',
        "! I_Scbo_ILM_Status_Text
        "! <br/> Collection of type 'I_Scbo_ILM_Status_TextType'
        i_scbo_ilm_status_text     TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'I_SCBO_ILM_STATUS_TEXT',
        "! P_Scbo_User
        "! <br/> Collection of type 'P_Scbo_UserType'
        p_scbo_user                TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'P_SCBO_USER',
        "! YY1_BCTYPE
        "! <br/> Collection of type 'YY1_BCTYPEType'
        yy_1_bctype                TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'YY_1_BCTYPE',
        "! YY1_GL_MAPPING
        "! <br/> Collection of type 'YY1_GL_MAPPINGType'
        yy_1_gl_mapping            TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'YY_1_GL_MAPPING',
        "! YY1_GRANTVALUEHELP
        "! <br/> Collection of type 'YY1_GRANTVALUEHELPType'
        yy_1_grantvaluehelp        TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'YY_1_GRANTVALUEHELP',
        "! YY1_RUCHCODELIST
        "! <br/> Collection of type 'YY1_RUCHCODELISTType'
        yy_1_ruchcodelist          TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'YY_1_RUCHCODELIST',
        "! YY1_VH_GRANTVALUEHELP
        "! <br/> Collection of type 'YY1_VH_GRANTVALUEHELPType'
        yy_1_vh_grantvaluehelp     TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'YY_1_VH_GRANTVALUEHELP',
        "! YY1_VH_YY_SPONSORED_CLASS
        "! <br/> Collection of type 'YY1_VH_YY_SPONSORED_CLASSType'
        yy_1_vh_yy_sponsored_class TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'YY_1_VH_YY_SPONSORED_CLASS',
        "! YY1_YY_SPONSORED_CLASS
        "! <br/> Collection of type 'YY1_YY_SPONSORED_CLASSType'
        yy_1_yy_sponsored_class    TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'YY_1_YY_SPONSORED_CLASS',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the function imports</p>
      BEGIN OF gcs_function_import,
        "! YY1_GL_MAPPINGSap_upsert
        "! <br/> See structure type {@link ..tys_parameters_1} for the parameters
        yy_1_gl_mappingsap_upsert  TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'YY_1_GL_MAPPINGSAP_UPSERT',
        "! YY1_GRANTVALUEHELPSap_upsert
        "! <br/> See structure type {@link ..tys_parameters_2} for the parameters
        yy_1_grantvaluehelpsap_ups TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'YY_1_GRANTVALUEHELPSAP_UPS',
        "! YY1_YY_SPONSORED_CLASSSap_upsert
        "! <br/> See structure type {@link ..tys_parameters_3} for the parameters
        yy_1_yy_sponsored_classsap TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'YY_1_YY_SPONSORED_CLASSSAP',
      END OF gcs_function_import.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the bound functions</p>
      BEGIN OF gcs_bound_function,
         "! Dummy field - Structure must not be empty
         dummy TYPE int1 VALUE 0,
      END OF gcs_bound_function.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for complex types</p>
      BEGIN OF gcs_complex_type,
         "! Dummy field - Structure must not be empty
         dummy TYPE int1 VALUE 0,
      END OF gcs_complex_type.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for entity types</p>
      BEGIN OF gcs_entity_type,
        "! <p class="shorttext synchronized">Internal names for I_GLAccountStdVHType</p>
        "! See also structure type {@link ..tys_i_glaccount_std_vhtype}
        BEGIN OF i_glaccount_std_vhtype,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF i_glaccount_std_vhtype,
        "! <p class="shorttext synchronized">Internal names for I_Scbo_ILM_Status_TextType</p>
        "! See also structure type {@link ..tys_i_scbo_ilm_status_text_typ}
        BEGIN OF i_scbo_ilm_status_text_typ,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF i_scbo_ilm_status_text_typ,
        "! <p class="shorttext synchronized">Internal names for P_Scbo_UserType</p>
        "! See also structure type {@link ..tys_p_scbo_user_type}
        BEGIN OF p_scbo_user_type,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF p_scbo_user_type,
        "! <p class="shorttext synchronized">Internal names for YY1_BCTYPEType</p>
        "! See also structure type {@link ..tys_yy_1_bctypetype}
        BEGIN OF yy_1_bctypetype,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF yy_1_bctypetype,
        "! <p class="shorttext synchronized">Internal names for YY1_GL_MAPPINGType</p>
        "! See also structure type {@link ..tys_yy_1_gl_mappingtype}
        BEGIN OF yy_1_gl_mappingtype,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! to_BCType
            to_bctype                  TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_BCTYPE',
            "! to_GLAccount
            to_glaccount               TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_GLACCOUNT',
            "! to_GrantID
            to_grant_id                TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_GRANT_ID',
            "! to__GrantID
            to_grant_id_2              TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_GRANT_ID_2',
            "! to_ILM_Status_Text
            to_ilm_status_text         TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_ILM_STATUS_TEXT',
            "! to_RCUHFlag
            to_rcuhflag                TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_RCUHFLAG',
            "! to_SAPSysAdminDataChangeUser
            to_sapsys_admin_data_chang TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_SAPSYS_ADMIN_DATA_CHANG',
            "! to_SAPSysAdminDataCreateUser
            to_sapsys_admin_data_creat TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_SAPSYS_ADMIN_DATA_CREAT',
            "! to_SponsoredClass
            to_sponsored_class         TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_SPONSORED_CLASS',
            "! to__SponsoredClass
            to_sponsored_class_2       TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_SPONSORED_CLASS_2',
          END OF navigation,
        END OF yy_1_gl_mappingtype,
        "! <p class="shorttext synchronized">Internal names for YY1_GRANTVALUEHELPType</p>
        "! See also structure type {@link ..tys_yy_1_grantvaluehelptype}
        BEGIN OF yy_1_grantvaluehelptype,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF yy_1_grantvaluehelptype,
        "! <p class="shorttext synchronized">Internal names for YY1_RUCHCODELISTType</p>
        "! See also structure type {@link ..tys_yy_1_ruchcodelisttype}
        BEGIN OF yy_1_ruchcodelisttype,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF yy_1_ruchcodelisttype,
        "! <p class="shorttext synchronized">Internal names for YY1_VH_GRANTVALUEHELPType</p>
        "! See also structure type {@link ..tys_yy_1_vh_grantvaluehelptype}
        BEGIN OF yy_1_vh_grantvaluehelptype,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF yy_1_vh_grantvaluehelptype,
        "! <p class="shorttext synchronized">Internal names for YY1_VH_YY_SPONSORED_CLASSType</p>
        "! See also structure type {@link ..tys_yy_1_vh_yy_sponsored_cla_2}
        BEGIN OF yy_1_vh_yy_sponsored_cla_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF yy_1_vh_yy_sponsored_cla_2,
        "! <p class="shorttext synchronized">Internal names for YY1_YY_SPONSORED_CLASSType</p>
        "! See also structure type {@link ..tys_yy_1_yy_sponsored_classtyp}
        BEGIN OF yy_1_yy_sponsored_classtyp,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF yy_1_yy_sponsored_classtyp,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define I_GLAccountStdVHType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_i_glaccount_std_vhtype RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define I_Scbo_ILM_Status_TextType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_i_scbo_ilm_status_text_typ RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define P_Scbo_UserType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_p_scbo_user_type RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_BCTYPEType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_bctypetype RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_GL_MAPPINGType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_gl_mappingtype RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_GRANTVALUEHELPType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_grantvaluehelptype RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_RUCHCODELISTType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_ruchcodelisttype RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_VH_GRANTVALUEHELPType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_vh_grantvaluehelptype RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_VH_YY_SPONSORED_CLASSType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_vh_yy_sponsored_cla_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_YY_SPONSORED_CLASSType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_yy_sponsored_classtyp RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_GL_MAPPINGSap_upsert</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_gl_mappingsap_upsert RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_GRANTVALUEHELPSap_upsert</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_grantvaluehelpsap_ups RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_YY_SPONSORED_CLASSSap_upsert</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_yy_sponsored_classsap RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define all primitive types</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS define_primitive_types RAISING /iwbep/cx_gateway.

ENDCLASS.



CLASS ZSC_GL_MAPPING IMPLEMENTATION.


  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'YY1_GL_MAPPING_CDS' ) ##NO_TEXT.

    def_i_glaccount_std_vhtype( ).
    def_i_scbo_ilm_status_text_typ( ).
    def_p_scbo_user_type( ).
    def_yy_1_bctypetype( ).
    def_yy_1_gl_mappingtype( ).
    def_yy_1_grantvaluehelptype( ).
    def_yy_1_ruchcodelisttype( ).
    def_yy_1_vh_grantvaluehelptype( ).
    def_yy_1_vh_yy_sponsored_cla_2( ).
    def_yy_1_yy_sponsored_classtyp( ).
    def_yy_1_gl_mappingsap_upsert( ).
    def_yy_1_grantvaluehelpsap_ups( ).
    def_yy_1_yy_sponsored_classsap( ).
    define_primitive_types( ).

  ENDMETHOD.


  METHOD define_primitive_types.

    DATA lo_primitive_type TYPE REF TO /iwbep/if_v4_pm_prim_type.


    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ACTIVE'
                            iv_element             = VALUE tys_types_for_prim_types-active( ) ).
    lo_primitive_type->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'BCTYPE'
                            iv_element             = VALUE tys_types_for_prim_types-bctype( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'BUDGET_CATEGORY'
                            iv_element             = VALUE tys_types_for_prim_types-budget_category( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'BUDGET_CATEGORY_DESCRIPTIO'
                            iv_element             = VALUE tys_types_for_prim_types-budget_category_descriptio( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'GLACCOUNT_BUKRS'
                            iv_element             = VALUE tys_types_for_prim_types-glaccount_bukrs( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'GLACCOUNT_SAKNR'
                            iv_element             = VALUE tys_types_for_prim_types-glaccount_saknr( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'GRANT_ID'
                            iv_element             = VALUE tys_types_for_prim_types-grant_id( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'PROJECT_ID'
                            iv_element             = VALUE tys_types_for_prim_types-project_id( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'RCUHFLAG'
                            iv_element             = VALUE tys_types_for_prim_types-rcuhflag( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SAP_DESCRIPTION'
                            iv_element             = VALUE tys_types_for_prim_types-sap_description( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SAP_DESCRIPTION_2'
                            iv_element             = VALUE tys_types_for_prim_types-sap_description_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SPONSORED_CLASS'
                            iv_element             = VALUE tys_types_for_prim_types-sponsored_class( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SPONSORED_CLASS_2'
                            iv_element             = VALUE tys_types_for_prim_types-sponsored_class_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

  ENDMETHOD.


  METHOD def_i_glaccount_std_vhtype.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'I_GLACCOUNT_STD_VHTYPE'
                                    is_structure              = VALUE tys_i_glaccount_std_vhtype( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'I_GLAccountStdVHType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'I_GLACCOUNT_STD_VH' ).
    lo_entity_set->set_edm_name( 'I_GLAccountStdVH' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'GLACCOUNT' ).
    lo_primitive_property->set_edm_name( 'GLAccount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GLACCOUNT_TEXT' ).
    lo_primitive_property->set_edm_name( 'GLAccount_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMPANY_CODE' ).
    lo_primitive_property->set_edm_name( 'CompanyCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GLACCOUNT_EXTERNAL' ).
    lo_primitive_property->set_edm_name( 'GLAccountExternal' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ALTERNATIVE_GLACCOUNT' ).
    lo_primitive_property->set_edm_name( 'AlternativeGLAccount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CHART_OF_ACCOUNTS' ).
    lo_primitive_property->set_edm_name( 'ChartOfAccounts' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GLACCOUNT_GROUP' ).
    lo_primitive_property->set_edm_name( 'GLAccountGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GLACCOUNT_TYPE' ).
    lo_primitive_property->set_edm_name( 'GLAccountType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RECONCILIATION_ACCOUNT_TYP' ).
    lo_primitive_property->set_edm_name( 'ReconciliationAccountType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_i_scbo_ilm_status_text_typ.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'I_SCBO_ILM_STATUS_TEXT_TYP'
                                    is_structure              = VALUE tys_i_scbo_ilm_status_text_typ( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'I_Scbo_ILM_Status_TextType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'I_SCBO_ILM_STATUS_TEXT' ).
    lo_entity_set->set_edm_name( 'I_Scbo_ILM_Status_Text' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'LANGUAGE' ).
    lo_primitive_property->set_edm_name( 'language' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CODE' ).
    lo_primitive_property->set_edm_name( 'code' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_p_scbo_user_type.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'P_SCBO_USER_TYPE'
                                    is_structure              = VALUE tys_p_scbo_user_type( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'P_Scbo_UserType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'P_SCBO_USER' ).
    lo_entity_set->set_edm_name( 'P_Scbo_User' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'NAME' ).
    lo_primitive_property->set_edm_name( 'name' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_yy_1_bctypetype.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'YY_1_BCTYPETYPE'
                                    is_structure              = VALUE tys_yy_1_bctypetype( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'YY1_BCTYPEType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'YY_1_BCTYPE' ).
    lo_entity_set->set_edm_name( 'YY1_BCTYPE' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'CODE' ).
    lo_primitive_property->set_edm_name( 'Code' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_yy_1_gl_mappingsap_upsert.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'YY_1_GL_MAPPINGSAP_UPSERT' ).
    lo_function->set_edm_name( 'YY1_GL_MAPPINGSap_upsert' ) ##NO_TEXT.

    lo_function_import = lo_function->create_function_import( 'YY_1_GL_MAPPINGSAP_UPSERT' ).
    lo_function_import->set_edm_name( 'YY1_GL_MAPPINGSap_upsert' ) ##NO_TEXT.


    lo_parameter = lo_function->create_parameter( 'RCUHFLAG' ).
    lo_parameter->set_edm_name( 'RCUHFlag' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'RCUHFLAG' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'BCTYPE' ).
    lo_parameter->set_edm_name( 'BCType' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'BCTYPE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'GRANT_ID' ).
    lo_parameter->set_edm_name( 'GrantID' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'GRANT_ID' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'BUDGET_CATEGORY' ).
    lo_parameter->set_edm_name( 'BudgetCategory' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'BUDGET_CATEGORY' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'BUDGET_CATEGORY_DESCRIPTIO' ).
    lo_parameter->set_edm_name( 'BudgetCategoryDescription' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'BUDGET_CATEGORY_DESCRIPTIO' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'SPONSORED_CLASS' ).
    lo_parameter->set_edm_name( 'SponsoredClass' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SPONSORED_CLASS' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'GLACCOUNT_BUKRS' ).
    lo_parameter->set_edm_name( 'GLAccount_BUKRS' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'GLACCOUNT_BUKRS' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'GLACCOUNT_SAKNR' ).
    lo_parameter->set_edm_name( 'GLAccount_SAKNR' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'GLACCOUNT_SAKNR' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ACTIVE' ).
    lo_parameter->set_edm_name( 'Active' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ACTIVE' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_entity_type( 'YY_1_GL_MAPPINGTYPE' ).

  ENDMETHOD.


  METHOD def_yy_1_gl_mappingtype.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'YY_1_GL_MAPPINGTYPE'
                                    is_structure              = VALUE tys_yy_1_gl_mappingtype( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'YY1_GL_MAPPINGType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'YY_1_GL_MAPPING' ).
    lo_entity_set->set_edm_name( 'YY1_GL_MAPPING' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_UUID' ).
    lo_primitive_property->set_edm_name( 'SAP_UUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RCUHFLAG' ).
    lo_primitive_property->set_edm_name( 'RCUHFlag' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RCUHFLAG_TEXT' ).
    lo_primitive_property->set_edm_name( 'RCUHFlag_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BCTYPE' ).
    lo_primitive_property->set_edm_name( 'BCType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BCTYPE_TEXT' ).
    lo_primitive_property->set_edm_name( 'BCType_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GRANT_ID' ).
    lo_primitive_property->set_edm_name( 'GrantID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GRANT_ID_TEXT' ).
    lo_primitive_property->set_edm_name( 'GrantID_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUDGET_CATEGORY' ).
    lo_primitive_property->set_edm_name( 'BudgetCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUDGET_CATEGORY_DESCRIPTIO' ).
    lo_primitive_property->set_edm_name( 'BudgetCategoryDescription' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SPONSORED_CLASS' ).
    lo_primitive_property->set_edm_name( 'SponsoredClass' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SPONSORED_CLASS_TEXT' ).
    lo_primitive_property->set_edm_name( 'SponsoredClass_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GLACCOUNT_BUKRS' ).
    lo_primitive_property->set_edm_name( 'GLAccount_BUKRS' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GLACCOUNT_SAKNR' ).
    lo_primitive_property->set_edm_name( 'GLAccount_SAKNR' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ACTIVE' ).
    lo_primitive_property->set_edm_name( 'Active' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER_TEXT' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_BY_USER_T' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedByUser_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LIFECYCLE_STATUS' ).
    lo_primitive_property->set_edm_name( 'SAP_LifecycleStatus' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LIFECYCLE_STATUS_TEXT' ).
    lo_primitive_property->set_edm_name( 'SAP_LifecycleStatus_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'UNIQUE_ID' ).
    lo_primitive_property->set_edm_name( 'UniqueID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_BCTYPE' ).
    lo_navigation_property->set_edm_name( 'to_BCType' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'YY_1_BCTYPETYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_GLACCOUNT' ).
    lo_navigation_property->set_edm_name( 'to_GLAccount' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'I_GLACCOUNT_STD_VHTYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_GRANT_ID' ).
    lo_navigation_property->set_edm_name( 'to_GrantID' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'YY_1_GRANTVALUEHELPTYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_GRANT_ID_2' ).
    lo_navigation_property->set_edm_name( 'to__GrantID' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'YY_1_VH_GRANTVALUEHELPTYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_ILM_STATUS_TEXT' ).
    lo_navigation_property->set_edm_name( 'to_ILM_Status_Text' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'I_SCBO_ILM_STATUS_TEXT_TYP' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_RCUHFLAG' ).
    lo_navigation_property->set_edm_name( 'to_RCUHFlag' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'YY_1_RUCHCODELISTTYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_SAPSYS_ADMIN_DATA_CHANG' ).
    lo_navigation_property->set_edm_name( 'to_SAPSysAdminDataChangeUser' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'P_SCBO_USER_TYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_SAPSYS_ADMIN_DATA_CREAT' ).
    lo_navigation_property->set_edm_name( 'to_SAPSysAdminDataCreateUser' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'P_SCBO_USER_TYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_SPONSORED_CLASS' ).
    lo_navigation_property->set_edm_name( 'to_SponsoredClass' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'YY_1_YY_SPONSORED_CLASSTYP' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_SPONSORED_CLASS_2' ).
    lo_navigation_property->set_edm_name( 'to__SponsoredClass' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'YY_1_VH_YY_SPONSORED_CLA_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

  ENDMETHOD.


  METHOD def_yy_1_grantvaluehelpsap_ups.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'YY_1_GRANTVALUEHELPSAP_UPS' ).
    lo_function->set_edm_name( 'YY1_GRANTVALUEHELPSap_upsert' ) ##NO_TEXT.

    lo_function_import = lo_function->create_function_import( 'YY_1_GRANTVALUEHELPSAP_UPS' ).
    lo_function_import->set_edm_name( 'YY1_GRANTVALUEHELPSap_upsert' ) ##NO_TEXT.


    lo_parameter = lo_function->create_parameter( 'PROJECT_ID' ).
    lo_parameter->set_edm_name( 'ProjectID' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'PROJECT_ID' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'SAP_DESCRIPTION' ).
    lo_parameter->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SAP_DESCRIPTION' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_entity_type( 'YY_1_GRANTVALUEHELPTYPE' ).

  ENDMETHOD.


  METHOD def_yy_1_grantvaluehelptype.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'YY_1_GRANTVALUEHELPTYPE'
                                    is_structure              = VALUE tys_yy_1_grantvaluehelptype( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'YY1_GRANTVALUEHELPType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'YY_1_GRANTVALUEHELP' ).
    lo_entity_set->set_edm_name( 'YY1_GRANTVALUEHELP' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_UUID' ).
    lo_primitive_property->set_edm_name( 'SAP_UUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROJECT_ID' ).
    lo_primitive_property->set_edm_name( 'ProjectID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER_TEXT' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_BY_USER_T' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedByUser_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_yy_1_ruchcodelisttype.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'YY_1_RUCHCODELISTTYPE'
                                    is_structure              = VALUE tys_yy_1_ruchcodelisttype( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'YY1_RUCHCODELISTType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'YY_1_RUCHCODELIST' ).
    lo_entity_set->set_edm_name( 'YY1_RUCHCODELIST' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'CODE' ).
    lo_primitive_property->set_edm_name( 'Code' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_yy_1_vh_grantvaluehelptype.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'YY_1_VH_GRANTVALUEHELPTYPE'
                                    is_structure              = VALUE tys_yy_1_vh_grantvaluehelptype( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'YY1_VH_GRANTVALUEHELPType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'YY_1_VH_GRANTVALUEHELP' ).
    lo_entity_set->set_edm_name( 'YY1_VH_GRANTVALUEHELP' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROJECT_ID' ).
    lo_primitive_property->set_edm_name( 'ProjectID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_UUID' ).
    lo_primitive_property->set_edm_name( 'sap_uuid' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_yy_1_vh_yy_sponsored_cla_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'YY_1_VH_YY_SPONSORED_CLA_2'
                                    is_structure              = VALUE tys_yy_1_vh_yy_sponsored_cla_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'YY1_VH_YY_SPONSORED_CLASSType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'YY_1_VH_YY_SPONSORED_CLASS' ).
    lo_entity_set->set_edm_name( 'YY1_VH_YY_SPONSORED_CLASS' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'SPONSORED_CLASS' ).
    lo_primitive_property->set_edm_name( 'SponsoredClass' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_UUID' ).
    lo_primitive_property->set_edm_name( 'sap_uuid' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_yy_1_yy_sponsored_classsap.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'YY_1_YY_SPONSORED_CLASSSAP' ).
    lo_function->set_edm_name( 'YY1_YY_SPONSORED_CLASSSap_upsert' ) ##NO_TEXT.

    lo_function_import = lo_function->create_function_import( 'YY_1_YY_SPONSORED_CLASSSAP' ).
    lo_function_import->set_edm_name( 'YY1_YY_SPONSORED_CLASSSap_upsert' ) ##NO_TEXT.


    lo_parameter = lo_function->create_parameter( 'SPONSORED_CLASS' ).
    lo_parameter->set_edm_name( 'SponsoredClass' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SPONSORED_CLASS_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'SAP_DESCRIPTION' ).
    lo_parameter->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SAP_DESCRIPTION_2' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_entity_type( 'YY_1_YY_SPONSORED_CLASSTYP' ).

  ENDMETHOD.


  METHOD def_yy_1_yy_sponsored_classtyp.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'YY_1_YY_SPONSORED_CLASSTYP'
                                    is_structure              = VALUE tys_yy_1_yy_sponsored_classtyp( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'YY1_YY_SPONSORED_CLASSType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'YY_1_YY_SPONSORED_CLASS' ).
    lo_entity_set->set_edm_name( 'YY1_YY_SPONSORED_CLASS' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_UUID' ).
    lo_primitive_property->set_edm_name( 'SAP_UUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SPONSORED_CLASS' ).
    lo_primitive_property->set_edm_name( 'SponsoredClass' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER_TEXT' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_BY_USER_T' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedByUser_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.
ENDCLASS.
