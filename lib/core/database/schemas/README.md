# Database Schema Files

This directory contains schema snapshots and generated files for database migrations.

## Files

- `drift_schema_v*.json` - Schema snapshots (JSON format) - **Keep these in version control**
- `schema_v*.dart` - Generated Dart classes from JSON schemas - **Can be regenerated**
- `schema.dart` - Helper file for schema utilities - **Can be regenerated**

## Regenerating Schema Classes

If the `.dart` files are missing, regenerate them with:

```bash
dart run drift_dev schema generate lib/core/database/schemas/ lib/core/database/schemas/
```

## What to Commit

✅ **Commit**: `drift_schema_v*.json` files (schema snapshots)  
⚠️ **Optional**: `schema_v*.dart` and `schema.dart` files (can be regenerated)

The JSON files are the source of truth for each schema version.
