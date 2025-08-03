/* checksum : 6b93ab5fcc9332529a522ebe1dfd6187 */
@cds.external : true
@protocol : 'rfc'
service abaptrialRFC {
  action BAPI_EPM_BP_CREATE(
    /** EPM: Business Partner header data ( BOR SEPM004 ) */
    @RFCParameterType : 'Import'
    HEADERDATA : DDIC.BAPI_EPM_BP_HEADER not null,
    /** EPM: Boolean flag to be used as BAPI parameter */
    @RFCParameterType : 'Import'
    PERSIST_TO_DB : DDIC.BAPI_EPM_BOOLEAN default 'ABAP_TRUE',
    /** EPM: Business Partner contact data ( BOR SEPM004 ) */
    @RFCParameterType : 'Table'
    CONTACTDATA : many DDIC.BAPI_EPM_BP_CONTACT,
    /** Return Parameter */
    @RFCParameterType : 'Table'
    RETURN : many DDIC.BAPIRET2
  ) returns BAPI_EPM_BP_CREATE.ResultType;

  type BAPI_EPM_BP_CREATE.ResultType {
    /** EPM: Business Partner ID to be used in BAPIs */
    @RFCParameterType : 'Export'
    BUSINESSPARTNERID : DDIC.BAPI_EPM_BP_ID;
    /** EPM: Business Partner contact data ( BOR SEPM004 ) */
    @RFCParameterType : 'Table'
    CONTACTDATA : many DDIC.BAPI_EPM_BP_CONTACT;
    /** Return Parameter */
    @RFCParameterType : 'Table'
    RETURN : many DDIC.BAPIRET2;
  };

  type DDIC.BAPI_EPM_BP_HEADER {
    BP_ID : String(10);
    BP_ROLE : String(3);
    EMAIL_ADDRESS : String(255);
    PHONE_NUMBER : String(30);
    FAX_NUMBER : String(30);
    WEB_ADDRESS : String(255);
    COMPANY_NAME : String(80);
    LEGAL_FORM : String(10);
    CURRENCY_CODE : String(5);
    CITY : String(40);
    POSTAL_CODE : String(10);
    STREET : String(60);
    BUILDING : String(10);
    COUNTRY : String(3);
    ADDRESS_TYPE : String(2);
    ADDRESS_VAL_START_DATE : Decimal;
    ADDRESS_VAL_END_DATE : Decimal;
    CREATED_BY : String(10);
    CREATED_AT : Decimal;
    CHANGED_BY : String(10);
    CHANGED_AT : Decimal;
  };

  type DDIC.BAPI_EPM_BOOLEAN {
    VALUE : String(1);
  };

  type DDIC.BAPI_EPM_BP_ID {
    BP_ID : String(10);
  };

  type DDIC.BAPI_EPM_BP_CONTACT {
    BP_ID : String(10);
    TITLE : String(10);
    FIRST_NAME : String(40);
    MIDDLE_NAME : String(40);
    LAST_NAME : String(40);
    NICKNAME : String(40);
    INITIALS : String(10);
    SEX : String(1);
    PHONE_NUMBER : String(30);
    FAX_NUMBER : String(30);
    EMAIL_ADDRESS : String(255);
    LANGUAGE : String(1);
    POSTAL_CODE : String(10);
    CITY : String(40);
    STREET : String(60);
    BUILDING : String(10);
    COUNTRY : String(3);
    ADDRESS_TYPE : String(2);
    ADDRESS_VAL_START_DATE : Decimal;
    ADDRESS_VAL_END_DATE : Decimal;
  };

  type DDIC.BAPIRET2 {
    TYPE : String(1);
    ID : String(20);
    @RFCAbapType : 'N'
    NUMBER : String(3);
    MESSAGE : String(220);
    LOG_NO : String(20);
    @RFCAbapType : 'N'
    LOG_MSG_NO : String(6);
    MESSAGE_V1 : String(50);
    MESSAGE_V2 : String(50);
    MESSAGE_V3 : String(50);
    MESSAGE_V4 : String(50);
    PARAMETER : String(32);
    ROW : Integer;
    FIELD : String(30);
    SYSTEM : String(10);
  };
};

