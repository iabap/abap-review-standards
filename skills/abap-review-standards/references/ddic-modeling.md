# DDIC tables, structures and reusable types

Apply this profile to new/changed custom tables, structures, table types, data elements and domains. Read [naming conventions](naming.md). Target release, language/platform rules and existing project contracts determine available artifacts.

## Required type-reference chain

Under this adopted profile, every elementary business field in a maintained custom DDIC table/structure must reference a data element that in turn references a domain. Do not directly declare CHAR/NUMC/DEC etc. to bypass that chain. This is a project modeling requirement, not a claim that SAP syntax forbids direct types.

Search and inspect standard data elements/domains first. Reuse only when business meaning, technical attributes, conversion behavior and texts fit; equal length alone is insufficient. Reuse suitable existing custom objects before creating duplicates. If no data element fits, create one; it may reuse a suitable standard/existing domain. Create a custom domain when no suitable domain exists. Do not change a standard object or a shared domain to satisfy one new field.

Production report/interface business structures should likewise type elementary components through verified DDIC elements or table-field references whose element/domain chain is verified. Temporary loop counters and isolated teaching fixtures are outside this business-model requirement. Includes, nested structures, table-valued components and object/data references need their corresponding supported types; they cannot all be assigned domains. Document their type graph, and obtain an explicit exception before replacing a required elementary chain with direct typing or a domain-less element due to a platform limitation. Do not weaken the rule silently.

## Before creation: field specification

Prepare a compact table: object/field, business meaning, key/null/required semantics, data element, domain, type/length/decimals, standard/custom decision, labels, currency/unit reference, foreign-key/search-help relationship and evidence status. Explain each new element/domain; do not invent a universal naming prefix outside project conventions. Read target definitions before claiming reuse is valid.

## Domain and data-element design

Define technical type, length, decimals, sign, case and output/conversion behavior deliberately. Preserve leading-zero identifiers; do not use generic text to avoid modeling dates, quantities or amounts. Distinguish internal storage from external serialization.

Use domains for shared technical/value semantics and data elements for field meaning, labels and documentation. Supply useful short/medium/long labels and required languages, not copied technical names. Choose fixed values only for stable enumerations; frequently maintained business configuration may need a check/configuration table. A domain value table is not a complete foreign-key definition, and Dictionary relationships do not replace server-side business validation. Do not assume every programmatic write enforces screen input checks.

## Table, structure and table-type design

- Define row grain, business/technical key and duplicate rules before fields. Decide client dependence explicitly; verify the target's client-field requirements. Avoid accidental cross-client modeling.
- Amount/quantity fields must have correct currency/unit reference fields and tables where required; two decimal places are not a universal currency rule. State date/time zone and amount conversion rules.
- Define actual foreign-key field mappings, client/language keys, cardinality and search-help behavior. A matching field name does not establish a relationship.
- Separate persisted rows, request/result structures and ALV presentation flags. Do not persist selection checkboxes just because the screen needs them.
- Decide flat versus deep structures and RFC/interface compatibility. For table types, define row type, standard/sorted/hashed access, key and uniqueness for the intended contract.
- Evaluate enhancement category and includes/appends without unsupported changes to standard objects.
- For database tables, justify delivery class, data class/size settings and buffering according to platform and usage. Do not default every table to full buffering or copy another table's settings blindly.
- Add indexes only for demonstrated access paths after inspecting existing keys/indexes and write cost.
- Decide maintenance permission, authorization grouping, logging/audit, retention and sensitive fields where relevant. Do not automatically generate unrestricted maintenance or embed credentials.

## Change, activation and delivery

Check where-used effects before changing shared domains/elements, keys, lengths, decimals or client dependence. Existing-data conversions may truncate values, create duplicate keys or require database adjustment. Preserve a baseline; plan migration, compatibility, downtime and rollback as needed. Never drop/recreate a populated table or run database adjustment merely to resolve an activation diagnostic.

Plan dependencies: domain -> data element -> dependent structures/tables -> table types/consumers, adjusted for reference-table/include relationships. Detect cycles and resolve actual activation order. Confirm package and transport for new objects; create/activate/adjust only within authorization. Read back active definitions, element/domain chains, keys, references and technical settings. Report missing or unsupported metadata explicitly; creation success alone is not complete modeling evidence.

Acceptance includes type chains, meaningful labels, reference-field correctness, dependency activation, consumer compatibility and safe handling of existing data. Validate actual permitted input/call paths when relevant; do not use business-data previews or mutations merely to verify metadata.

Sources: [SAP domains](https://help.sap.com/saphelp_snc70/helpdata/en/cf/21ede5446011d189700000e8322d00/content.htm), [currency/quantity references](https://help.sap.com/saphelp_snc70/helpdata/en/cf/21ea5d446011d189700000e8322d00/content.htm), [existing-field changes](https://help.sap.com/docs/PRODUCT_ID/6f3c662f6c4b1014b3c1f279a90f707f/cf21ec0a446011d189700000e8322d00.html). These explain mechanisms; verify target-specific support.
