# aws/amplify-app

One AWS Amplify (Gen 1) hosting app: the app, its branches and its custom
domain. Written to import the frontends first created in the console; each
setting mirrors what the console holds, so the first plan after import shows no
changes.

- The GitHub connection is made once in the console and never stored here
  (`access_token`/`oauth_token` are ignored).
- `aws_account_id` pins the provider to one account: a dev unit can never touch prod.
- An `amplify.yml` in the repository takes precedence over `build_spec`.

Used by tvs-iac `_envcommon/amplify-app.hcl` (units under `platform/<env>/frontends/<app>`).
