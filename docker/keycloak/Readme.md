# Keycloak Initial Startup Known Issue

## Issue

When starting a Keycloak container for the first time, the following error may occur:

```
KC-SERVICES0075: Failed to get theme request: java.lang.RuntimeException: Temporary directory /opt/keycloak/bin/../data/tmp does not exist and it was not possible to create it.
```

This happens because the temporary directory required by Keycloak does not exist or lacks the proper permissions.

## Resolution

To fix this issue, follow these steps:

```bash
docker exec -u root keycloak mkdir -p /opt/keycloak/data/tmp
docker exec -u 0 keycloak chown -R keycloak:root /opt/keycloak/data
```