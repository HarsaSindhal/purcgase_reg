CLASS zcl_multi_grn_vertual DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_MULTI_GRN_VERTUAL IMPLEMENTATION.


  METHOD if_sadl_exit_calc_element_read~calculate.

  TYPES:
    BEGIN OF ty_grn,
      accountingdocument       TYPE zcds_multi_grn-AccountingDocument,
      fiscalyear               TYPE zcds_multi_grn-FiscalYear,
      companycode              TYPE zcds_multi_grn-CompanyCode,
      purchasingdocument       TYPE zcds_multi_grn-PurchasingDocument,
      purchasingdocumentitem   TYPE zcds_multi_grn-PurchasingDocumentItem,
      miro                     TYPE zcds_multi_grn-miro,
      grnnumber                TYPE zcds_multi_grn-GRNNumber,
      grnfiscalyear             TYPE zcds_multi_grn-GRNFiscalYear,
    END OF ty_grn.

  TYPES:
    BEGIN OF ty_group,
      accountingdocument       TYPE zcds_multi_grn-AccountingDocument,
      fiscalyear               TYPE zcds_multi_grn-FiscalYear,
      companycode              TYPE zcds_multi_grn-CompanyCode,
      purchasingdocument       TYPE zcds_multi_grn-PurchasingDocument,
      purchasingdocumentitem   TYPE zcds_multi_grn-PurchasingDocumentItem,
      miro                     TYPE zcds_multi_grn-miro,
      grn_list                 TYPE string,
    END OF ty_group.

  DATA:
    lt_original TYPE STANDARD TABLE OF ty_grn,
    lt_group    TYPE HASHED TABLE OF ty_group
                WITH UNIQUE KEY
                  accountingdocument
                  fiscalyear
                  companycode
                  purchasingdocument
                  purchasingdocumentitem
                  miro.

  FIELD-SYMBOLS:
    <ls_original> TYPE ty_grn,
    <ls_group>    TYPE ty_group,
    <ls_calc>     TYPE any,
    <lv_grnlist>  TYPE any.

*--------------------------------------------------------------------*
* Copy original CDS data
*--------------------------------------------------------------------*

  lt_original = CORRESPONDING #( it_original_data ).

*--------------------------------------------------------------------*
* Build GRN list
*--------------------------------------------------------------------*

  LOOP AT lt_original ASSIGNING <ls_original>.

    IF <ls_original>-grnnumber IS INITIAL.
      CONTINUE.
    ENDIF.

    READ TABLE lt_group
      ASSIGNING <ls_group>
      WITH TABLE KEY
        accountingdocument      = <ls_original>-accountingdocument
        fiscalyear              = <ls_original>-fiscalyear
        companycode             = <ls_original>-companycode
        purchasingdocument      = <ls_original>-purchasingdocument
        purchasingdocumentitem  = <ls_original>-purchasingdocumentitem
        miro                    = <ls_original>-miro.

*--------------------------------------------------------------------*
* First GRN for this MIRO/PO combination
*--------------------------------------------------------------------*

    IF sy-subrc <> 0.

      INSERT VALUE #(
        accountingdocument      = <ls_original>-accountingdocument
        fiscalyear              = <ls_original>-fiscalyear
        companycode             = <ls_original>-companycode
        purchasingdocument      = <ls_original>-purchasingdocument
        purchasingdocumentitem  = <ls_original>-purchasingdocumentitem
        miro                    = <ls_original>-miro
        grn_list                = CONV string(
                                    <ls_original>-grnnumber )
      )
      INTO TABLE lt_group.

*--------------------------------------------------------------------*
* Another GRN for same MIRO/PO
*--------------------------------------------------------------------*

    ELSE.

      DATA(lv_grn) = CONV string(
                       <ls_original>-grnnumber ).

      DATA(lv_grn_exists) = abap_false.

      SPLIT <ls_group>-grn_list AT ','
        INTO TABLE DATA(lt_existing_grns).

      LOOP AT lt_existing_grns
        ASSIGNING FIELD-SYMBOL(<lv_existing_grn>).

        CONDENSE <lv_existing_grn>.

        IF <lv_existing_grn> = lv_grn.
          lv_grn_exists = abap_true.
          EXIT.
        ENDIF.

      ENDLOOP.

*--------------------------------------------------------------------*
* Add GRN only if it does not already exist
*--------------------------------------------------------------------*

      IF lv_grn_exists = abap_false.

        IF <ls_group>-grn_list IS INITIAL.

          <ls_group>-grn_list = lv_grn.

        ELSE.

          <ls_group>-grn_list =
            |{ <ls_group>-grn_list }, { lv_grn }|.

        ENDIF.

      ENDIF.

    ENDIF.

  ENDLOOP.

*--------------------------------------------------------------------*
* Put calculated value back into CDS result
*--------------------------------------------------------------------*

  LOOP AT it_original_data
       ASSIGNING FIELD-SYMBOL(<ls_orig_any>).

    DATA(lv_index) = sy-tabix.

    READ TABLE lt_original
      ASSIGNING <ls_original>
      INDEX lv_index.

    IF sy-subrc <> 0.
      CONTINUE.
    ENDIF.

    READ TABLE lt_group
      ASSIGNING <ls_group>
      WITH TABLE KEY
        accountingdocument      = <ls_original>-accountingdocument
        fiscalyear              = <ls_original>-fiscalyear
        companycode             = <ls_original>-companycode
        purchasingdocument      = <ls_original>-purchasingdocument
        purchasingdocumentitem  = <ls_original>-purchasingdocumentitem
        miro                    = <ls_original>-miro.

    IF sy-subrc = 0.

      READ TABLE ct_calculated_data
        ASSIGNING <ls_calc>
        INDEX lv_index.

      IF sy-subrc = 0.

        ASSIGN COMPONENT 'GRNLIST'
          OF STRUCTURE <ls_calc>
          TO <lv_grnlist>.

        IF sy-subrc = 0.
          <lv_grnlist> = <ls_group>-grn_list.
        ENDIF.

      ENDIF.

    ENDIF.

  ENDLOOP.

ENDMETHOD.
ENDCLASS.
