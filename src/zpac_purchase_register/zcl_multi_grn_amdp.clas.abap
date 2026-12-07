CLASS zcl_multi_grn_amdp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES if_amdp_marker_hdb.
    INTERFACES if_oo_adt_classrun.

    CLASS-METHODS get_multi_grn
      FOR TABLE FUNCTION ztf_multi_grn.

protected section.
private section.
ENDCLASS.



CLASS ZCL_MULTI_GRN_AMDP IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    SELECT *
      FROM ztf_multi_grn
      INTO TABLE @DATA(it).

    out->write( it ).

  ENDMETHOD.


  METHOD get_multi_grn
    BY DATABASE FUNCTION
    FOR HDB
    LANGUAGE SQLSCRIPT
    OPTIONS READ-ONLY
    USING zcds_multi_grn.

    RETURN

      SELECT
        a.MANDT                    AS MANDT,
        a.AccountingDocument       AS AccountingDocument,
        a.taxitemgroup             AS taxitemgroup,
        a.FiscalYear               AS FiscalYear,
        a.CompanyCode              AS CompanyCode,
        a.PurchasingDocument       AS PurchasingDocument,
        a.PurchasingDocumentItem   AS PurchasingDocumentItem,
        a.miro                     AS MIRO,

*        CAST(
*          STRING_AGG(
*            a.GRNNumber,
*            ', ' ORDER BY a.GRNNumber
*          )
*          AS NVARCHAR(500)
*        ) AS GRNLIST

         CASE
  WHEN COUNT(DISTINCT a.GRNNumber) > 1
  THEN CAST(
    STRING_AGG(
      a.GRNNumber,
      ', ' ORDER BY a.GRNNumber
    ) AS NVARCHAR(500)
  )
  ELSE CAST(NULL AS NVARCHAR(500))
END AS GRNLIST

      FROM
      (
        SELECT DISTINCT
          MANDT,
          AccountingDocument,
          taxitemgroup,
          FiscalYear,
          CompanyCode,
          PurchasingDocument,
          PurchasingDocumentItem,
          miro,
          GRNNumber

        FROM zcds_multi_grn

        WHERE GRNNumber IS NOT NULL
          AND GRNNumber <> ''

      ) AS a

      GROUP BY
        a.MANDT,
        a.AccountingDocument,
        a.taxitemgroup,
        a.FiscalYear,
        a.CompanyCode,
        a.PurchasingDocument,
        a.PurchasingDocumentItem,
        a.miro;

  ENDMETHOD.
ENDCLASS.
