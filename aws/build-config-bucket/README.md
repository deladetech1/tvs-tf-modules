# aws/build-config-bucket

A private, versioned, encrypted S3 bucket holding the frontends' build settings
as `.env` files (`files`: key => contents), and an inline read policy on each
Amplify service role in `reader_role_names`. The Amplify build downloads its
files (TVS_ENV_FILES) through `scripts/tvs-env.sh` in each frontend repo.

Used by tvs-iac `_envcommon/build-config-bucket.hcl`.
