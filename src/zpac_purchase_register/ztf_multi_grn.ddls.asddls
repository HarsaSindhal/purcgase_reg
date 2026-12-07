@EndUserText.label: 'Multiple GRN Aggregation'
@ClientHandling.type: #CLIENT_DEPENDENT
@ClientHandling.algorithm: #SESSION_VARIABLE
@AccessControl.authorizationCheck: #NOT_REQUIRED

define table function ZTF_MULTI_GRN
  returns
  {
    MANDT                   : abap.clnt;
    AccountingDocument      : abap.char(10);
    taxitemgroup            : abap.char(3);
    FiscalYear              : abap.numc(4);
    CompanyCode             : abap.char(4);
    PurchasingDocument      : abap.char(10);
    PurchasingDocumentItem  : abap.numc(5);
    MIRO                    : abap.char(10);
    GRNLIST                 : abap.char(500);
  }
  implemented by method
    ZCL_MULTI_GRN_AMDP=>GET_MULTI_GRN;