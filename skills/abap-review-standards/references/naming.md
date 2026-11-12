# Naming conventions

These are fallback project conventions when no established scheme exists, not SAP-mandated prefixes. Preserve existing public names/contracts and the project's registered namespace; do not rename existing objects for appearance. Verify object-name/field-name limits, reserved names and collisions on the target before creation. Names below are illustrative, not confirmed SAP objects.

## Repository objects

Use a short controlled functional area token where useful, and a stable English business noun. The area describes function/module, not a personal SID/client or a required company identifier.

| Object | Default pattern | Fictitious example |
| --- | --- | --- |
| Database table | ZT_<AREA>_<ENTITY> | ZT_DEMO_REQUEST |
| Shared structure | ZS_<AREA>_<PURPOSE> | ZS_DEMO_REQUEST |
| Detail / summary structure | ZS_<AREA>_<PURPOSE>_D / _S | ZS_DEMO_RESULT_D |
| Dictionary table type | ZTT_<AREA>_<PURPOSE> | ZTT_DEMO_RESULT_D |
| Data element | ZDE_<MEANING> | ZDE_REQUEST_STATE |
| Domain | ZDM_<VALUE_SEMANTICS> | ZDM_REQUEST_STATE |
| Function group | ZFG_<AREA>_<PURPOSE> | ZFG_DEMO_REQUEST |
| Ordinary function module | Z_<AREA>_<OBJECT>_<ACTION> | Z_DEMO_REQUEST_VALIDATE |
| Remote interface FM | <CUSTOM_OBJECT>_RFC_<ACTION> for an existing custom object name. Otherwise use Z_RFC_<AREA>_<OBJECT>_<ACTION>. | ZR_DEMO_RFC_READ or Z_RFC_DEMO_REQUEST_SAVE |
| Global class | ZCL_<AREA>_<RESPONSIBILITY> | ZCL_DEMO_REQUEST_SERVICE |
| Report-specific service | ZCL_<REPORT>_SERVICE | ZCL_ZR_DEMO_LIST_SERVICE |
| Report type interface (if needed) | ZIF_<REPORT>_TYPES | ZIF_ZR_DEMO_LIST_TYPES |
| Global interface | ZIF_<AREA>_<CONTRACT> | ZIF_DEMO_REQUEST_TYPES |
| New report | ZR_<AREA>_<PURPOSE> | ZR_DEMO_REQUEST_LIST |

Adapt to existing project conventions, including Y or registered namespaces, rather than adding competing prefixes. Detail/summary suffixes are optional where the full semantic name is clearer. Domain/element names describe reusable meaning, not the first table that used them. Do not create a domain per field when shared semantics fit.

Name FMs for a stable object and clear action (READ, VALIDATE, CREATE, CANCEL, etc.); distinguish read from mutation. Prefer specific purpose over PROCESS/DATA/TEST. Do not put RFC in a name as a substitute for checking remote enablement or interface compatibility. Function-group include names follow the actual generated/namespace rules; do not invent independent include prefixes.

New FMs intended as remotely invoked interfaces include an explicit RFC token. When deriving the name from an existing Z/Y object name, reuse that name directly as the default base. For example, use ZR_DEMO_RFC_READ and omit the extra prefix in Z_ZR_DEMO_RFC_READ. An established ZRFC_ convention can use ZRFC_ZR_DEMO_READ, where ZRFC_ identifies the interface and ZR_DEMO preserves the source object name. Preserve the project's established base prefix: for example, a ZFM_ project may use ZFM_<AREA>_RFC_<OBJECT>_<ACTION>, such as ZFM_DEMO_RFC_REQUEST_SAVE. Select one documented placement per project. An HTTP adapter alone does not make a local FM an RFC endpoint; label according to the actual exposed contract. Naming is separate from verified remote enablement, authorization and parameter compatibility. Do not rename an existing externally called FM automatically; plan caller migration or a compatible wrapper only when authorized. Check target name length/collisions before creation.

## Fields and type names

REPORT technical names follow the project pattern above; the maintained title/description must be Chinese business description + actual program name, for example 采购明细查询（ZR_DEMO_PURCHASE）. Follow REPORT-TITLE-01 in [language texts](language-texts.md) for metadata, visible titles and length checks.

Use stable uppercase English business names for DDIC fields, consistently abbreviated, such as REQUEST_ID, ITEM_NO, STATUS, AMOUNT, CURRENCY, QUANTITY, UNIT, CREATED_AT. Reuse the project's verified standard semantic field names when applicable; avoid generic FIELD1, VALUE1 or TEXT for unrelated meanings. Do not add variable prefixes such as LV_/LS_/LT_ to Dictionary field names.

The same concept should keep the same field name and compatible semantic type across table, structure, report and interface; map external API names explicitly when the contract differs. Separate IDs from display texts, document dates from timestamps, and amounts from quantities. Keep AMOUNT/CURRENCY and QUANTITY/UNIT pairings unambiguous; specify meaningful names when several pairs coexist. Selection flags and display statuses belong in presentation structures when not persisted business facts.

Recommended local defaults, when consistent with the codebase: lv_/ls_/lt_ for local values/structures/tables, lo_ for references, gv_/gs_/gt_ for unavoidable report/group globals, lc_/gc_ for constants; ty_s_/ty_t_ for local structure/table types. Use iv_/is_/it_ importing, ev_/es_/et_ exporting, cv_/cs_/ct_ changing, rv_/rs_/rt_ returning and io_ for importing objects where the target construct supports them. FM TABLES conventions follow the existing contract; do not rename or convert parameters mechanically. In a class, scope-specific member naming may be more appropriate than global prefixes.

## Review before publication

Check name -> purpose, uniqueness, target legality, labels, type-reference chain and caller compatibility. Document agreed abbreviations and roles; avoid SID/client, personal names, credentials or temporary version markers in reusable object names. Existing externally used names change only with an explicit migration decision.
