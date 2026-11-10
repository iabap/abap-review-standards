# Interface and JSON development conventions

Adopt contract-first payload design and practical caller examples. This profile applies to FM/RFC and HTTP adapters as appropriate; exact libraries, signatures and feature availability must be read from the target.

## Define the actual external contract

Start from a representative request/response and a field mapping table, not a library comparison alone. Specify external name/case, ABAP type, length/precision, requiredness, missing/null/initial behavior, dates/time zones, currency/unit, arrays, nesting and error response. Keep identifiers as strings and apply EXT-ID-01 to distinguish SAP padding from meaningful leading zeros.

Initial ABAP values alone cannot express all distinct external states. Define whether each relevant field is omitted, null, empty string, zero or false. Preserve explicit per-row state when tables are sorted, inserted into or deleted from; do not attach state only to a transient row index. Test quotes, backslashes, control characters and Unicode through the chosen serializer.

Use a verified serializer and explicit name/state rules rather than manual JSON string concatenation. Check the installed implementation's version and options before relying on case conversion or other public examples. Centralize reusable formatting/validation while keeping business assignments easy to follow; see [FM organization](function-modules.md).

## Mandatory EXT-ID-01 — Leading zeros at external interfaces

Apply this contract to every integration with an external system, including RFC, HTTP and message adapters. For SAP business identifiers whose verified internal format uses zero padding, normalize external input to that internal format before lookup or business processing. Convert the corresponding outgoing identifiers to the unpadded external format at the interface boundary, including nested items and outbound requests. Keep identifiers as strings in the payload. For example, a numeric identifier with a verified internal width of 10 maps `12345` to `0000012345` on input and back to `12345` on output.

Document the conversion per field. Use the target's verified DDIC conversion rule when applicable and check its length and handling of nonnumeric values. Apply the conversion once at the adapter boundary. Preserve blanks, nulls and missing values as agreed. Validate invalid and overlong values without truncation, and define all-zero handling explicitly. Identifiers whose leading zeros carry business meaning, fixed-width external identifiers and other text values follow their own contract. Preserve published interfaces until a compatible migration or version change is agreed.

Verify both directions with short and already padded inputs, nested items, alphanumeric identifiers, empty and all-zero values, overlength input and values whose leading zeros must be preserved.

## Failure and compatibility

Validate before sending. Serialization failure must clear invalid output, return an actionable error and prevent the business send. Distinguish a successful technical call from business acceptance. Preserve upstream causes without leaking credentials or unrestricted payloads. Keep transaction ownership and retry/duplicate policy explicit; see the recommended [batch/state profile](batch-state.md).

Contract changes must account for existing callers and omitted versus explicitly cleared fields. Supply normal and edge payload examples and runnable adapter examples when requested. Compare the actual serialized structure and values, not merely whether the output is parseable JSON.

## Acceptance

Check naming/case, missing/null/empty/zero/false, escaping, strings with leading zeros, nested/empty collections, per-row state after table changes, length/precision errors and failure followed by a valid call. Verify both request and response paths that the task changes. Report local, internal RFC and external integration checks separately; do not extrapolate between them.
