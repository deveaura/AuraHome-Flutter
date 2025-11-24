# Database Migrations

This directory contains database migration files for the app. Each migration is a separate file that handles the upgrade from one schema version to another.

## Current Status

**Fresh Database (v1)**: The database has been reset to version 1 with a clean schema containing only the `firebase_topics` table. No migrations exist yet.

## Structure

```
migrations/
├── README.md
└── (Future migration files will be added here)
```

## How Migrations Work

1. **Schema Files**: Located in `schemas/` directory
   - `drift_schema_v1.json` - Version 1 schema (snapshot)
   - `drift_schema_v2.json` - Version 2 schema (snapshot)
   - `schema_v1.dart` - Generated Dart code for v1
   - `schema_v2.dart` - Generated Dart code for v2

2. **Migration Files**: Located in this directory
   - Each migration file handles the upgrade logic between versions
   - Migrations are applied sequentially in `app_database.dart`

## Adding a New Migration

When you need to add a new migration (e.g., v2 to v3):

### Step 1: Update your table schema
Edit the table file in `lib/core/database/tables/` with your changes.

### Step 2: Bump the schema version
In `app_database.dart`, update:
```dart
@override
int get schemaVersion => 3; // Changed from 2 to 3
```

### Step 3: Export the new schema
Run this command to generate the new schema snapshot:
```bash
dart run drift_dev schema dump lib/core/database/app_database.dart lib/core/database/schemas/
```

This creates `drift_schema_v3.json`.

### Step 4: Generate schema classes
```bash
dart run drift_dev schema generate lib/core/database/schemas/ lib/core/database/schemas/
```

This generates `schema_v3.dart` from the JSON files.

### Step 5: Create the migration file
Create `migration_v2_to_v3.dart` in this directory:

```dart
import 'package:drift/drift.dart';

class MigrationV2ToV3 {
  static Future<void> migrate(Migrator m, GeneratedDatabase db) async {
    // Your migration logic here
    // Example: Add a new column
    // await m.addColumn(yourTable, yourTable.newColumn);
  }
}
```

### Step 6: Register the migration
In `app_database.dart`, add the migration to the strategy:

```dart
import 'migrations/migration_v2_to_v3.dart';

@override
MigrationStrategy get migration {
  return MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from == 1) {
        await MigrationV1ToV2.migrate(migrator, this);
      }
      if (from <= 2) {
        await MigrationV2ToV3.migrate(migrator, this);
      }
    },
  );
}
```

### Step 7: Run build_runner
```bash
dart run build_runner build --delete-conflicting-outputs
```

## Testing Migrations

You can write tests for your migrations using the schema files. See Drift documentation for details on migration testing.

## Benefits of This Approach

✅ **Version Control** - Each schema version is tracked as a file  
✅ **Testable** - Migrations can be unit tested  
✅ **Verifiable** - Drift can verify migration correctness  
✅ **Organized** - Clean separation of concerns  
✅ **Maintainable** - Easy to see what changed between versions

## Current Migrations

### v1 → v2 (migration_v1_to_v2.dart)
- Added `teacherName` column to `cart_items` table
- Added `imageUrl` column to `cart_items` table
