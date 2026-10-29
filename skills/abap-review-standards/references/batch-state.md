# Batch, retry and shared-state engineering recommendations

These are recommended design checks, not a claim that every project already uses a particular checkpoint, log table or cache framework. Apply according to the actual side effects and volume; do not create extra infrastructure for a small read-only task.

## Jobs and bulk processing

Provide a headless entry with explicit selection and bounded packages. Define progress, success/failure/skipped counts and diagnostics tied to business keys. For mutating work, decide package transaction boundaries, partial success, restart scope and idempotency. Advance a checkpoint only after the corresponding durable outcome; document how a restart avoids both skipped work and duplicate effects. Changing selection/target/mode may invalidate old progress and must be handled explicitly.

## Interfaces and retries

Define request correlation, result per item/step, commit owner and retryable error classes. A timeout can leave the remote outcome uncertain; reconcile by business/request key before resending a mutating request. Bound retries and record final failure, partial success or uncertainty. Do not assume the local transaction and a remote operation commit atomically.

Logs should make the failed step and recovery action understandable, without storing secrets or unrestricted business payloads. Decide which system/client owns the log and how related events are correlated.

## Caches and global state

Include the necessary target/client/organizational/language/date dimensions in cache keys. Define lifetime, invalidation and per-call initialization. Avoid reusing an earlier request's payload/status when a new call fails or changes context. Shared class attributes and function-group globals require explicit ownership; a fresh object may be a simpler boundary.

## Verification

Where relevant, exercise second call, changed context, failure halfway through a package, restart, duplicate delivery, ambiguous timeout and stale-cache scenarios. Verify no skipped/duplicated business effect and accurate per-item outcomes. Design these tests within authorized access and side effects; simulated failure is not permission to disrupt a live job.
