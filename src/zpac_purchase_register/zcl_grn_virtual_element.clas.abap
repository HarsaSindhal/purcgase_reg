
CLASS zcl_grn_virtual_element DEFINITION
PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
   INTERFACES if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_GRN_VIRTUAL_ELEMENT IMPLEMENTATION.


  METHOD if_sadl_exit_calc_element_read~calculate.

DATA totalhou type string.
DATA lt_original_data TYPE STANDARD TABLE OF ZCDS_PUR_REG_CUBE.
    lt_original_data = CORRESPONDING #( it_original_data ).

LOOP AT lt_original_data ASSIGNING FIELD-SYMBOL(<ls_data>).
SELECT SINGLE GRNLIST FROM ZCDS_PUR_REG_CUBE as a

WHERE AccountingDocument = @<ls_data>-AccountingDocument

and TaxItemGroup = @<ls_data>-TaxItemGroup

and PurchasingDocument = @<ls_data>-PurchasingDocument

and PurchasingDocumentItem = @<ls_data>-PurchasingDocumentItem

INTO @DATA(COUNROW).




ENDLOOP.
ct_calculated_data = CORRESPONDING #( lt_original_data ).
ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
  ENDMETHOD.
ENDCLASS.
