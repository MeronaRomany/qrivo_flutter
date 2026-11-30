// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_qr_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $SaveQrDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $SaveQrDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $SaveQrDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<SaveQrDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorSaveQrDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $SaveQrDatabaseBuilderContract databaseBuilder(String name) =>
      _$SaveQrDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $SaveQrDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$SaveQrDatabaseBuilder(null);
}

class _$SaveQrDatabaseBuilder implements $SaveQrDatabaseBuilderContract {
  _$SaveQrDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $SaveQrDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $SaveQrDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<SaveQrDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$SaveQrDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$SaveQrDatabase extends SaveQrDatabase {
  _$SaveQrDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  SaveQrDao? _saveQrDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `SaveQrEntity` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `qrImage` BLOB NOT NULL, `qrTitle` TEXT NOT NULL, `qrContent` TEXT NOT NULL, `createdAt` INTEGER NOT NULL)');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  SaveQrDao get saveQrDao {
    return _saveQrDaoInstance ??= _$SaveQrDao(database, changeListener);
  }
}

class _$SaveQrDao extends SaveQrDao {
  _$SaveQrDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _saveQrEntityInsertionAdapter = InsertionAdapter(
            database,
            'SaveQrEntity',
            (SaveQrEntity item) => <String, Object?>{
                  'id': item.id,
                  'qrImage': item.qrImage,
                  'qrTitle': item.qrTitle,
                  'qrContent': item.qrContent,
                  'createdAt': item.createdAt
                }),
        _saveQrEntityDeletionAdapter = DeletionAdapter(
            database,
            'SaveQrEntity',
            ['id'],
            (SaveQrEntity item) => <String, Object?>{
                  'id': item.id,
                  'qrImage': item.qrImage,
                  'qrTitle': item.qrTitle,
                  'qrContent': item.qrContent,
                  'createdAt': item.createdAt
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<SaveQrEntity> _saveQrEntityInsertionAdapter;

  final DeletionAdapter<SaveQrEntity> _saveQrEntityDeletionAdapter;

  @override
  Future<List<SaveQrEntity>> findAllSaveQr() async {
    return _queryAdapter.queryList(
        'SELECT * FROM SaveQrEntity ORDER BY createdAt DESC',
        mapper: (Map<String, Object?> row) => SaveQrEntity(
            id: row['id'] as int?,
            qrImage: row['qrImage'] as Uint8List,
            qrTitle: row['qrTitle'] as String,
            qrContent: row['qrContent'] as String,
            createdAt: row['createdAt'] as int));
  }

  @override
  Future<void> insertSaveQr(SaveQrEntity qrEntity) async {
    await _saveQrEntityInsertionAdapter.insert(
        qrEntity, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteSaveQr(SaveQrEntity qrEntity) async {
    await _saveQrEntityDeletionAdapter.delete(qrEntity);
  }
}
