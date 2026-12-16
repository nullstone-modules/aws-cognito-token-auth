# aws-cognito-token-auth
Injects the user pool and client ids so that you can authenticate users in the cognito user pool.

## User pool in another AWS account

If the connected user pool provides `access_role_arn`, the application is allowed to assume that role and receives its ARN in `COGNITO_ROLE_ARN`.
Assume this role to call Cognito. `COGNITO_ROLE_ARN` is blank if there is no role.

If the connected user pool provides access keys, the application also receives `COGNITO_ACCESS_KEY_ID` and `COGNITO_SECRET_ACCESS_KEY`.
If both are provided, prefer the role.
