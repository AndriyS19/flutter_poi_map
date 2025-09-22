import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:test_maps/core/constants/db_constants.dart';
import 'package:test_maps/data/models/poi_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await initDatabase();
    return _database!;
  }

  Future<void> clearAllPois() async {
    final db = await database;
    await db.delete(DatabaseConstants.poiTable);
  }

  Future<Database> initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, DatabaseConstants.databaseName);

    return await openDatabase(
      path,
      version: DatabaseConstants.databaseVersion,
      onCreate: _createTables,
      onOpen: (db) async {
        await _insertSampleData(db);
      },
    );
  }

  Future<void> _createTables(Database db, int version) async {
    await db.execute('''
      CREATE TABLE ${DatabaseConstants.poiTable} (
        ${DatabaseConstants.columnId} INTEGER PRIMARY KEY AUTOINCREMENT,
        ${DatabaseConstants.columnName} TEXT NOT NULL,
        ${DatabaseConstants.columnDescription} TEXT,
        ${DatabaseConstants.columnLatitude} REAL NOT NULL,
        ${DatabaseConstants.columnLongitude} REAL NOT NULL,
        ${DatabaseConstants.columnCategory} TEXT
      )
    ''');
  }

  Future<void> _insertSampleData(Database db) async {
    final count = Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM ${DatabaseConstants.poiTable}'));

    if (count == 0) {
      final samplePois = [
        PoiModel(
          name: 'National Mall',
          description: 'The iconic national park in downtown Washington, D.C.',
          latitude: 38.8895,
          longitude: -77.0353,
          category: 'park',
        ),
        PoiModel(
          name: 'White House',
          description: 'Official residence and workplace of the U.S. President',
          latitude: 38.8977,
          longitude: -77.0365,
          category: 'landmark',
        ),
        PoiModel(
          name: 'Lincoln Memorial',
          description: 'Famous monument honoring Abraham Lincoln',
          latitude: 38.8893,
          longitude: -77.0502,
          category: 'historical',
        ),
        PoiModel(
          name: 'Smithsonian National Air and Space Museum',
          description: 'Museum showcasing aviation and space artifacts',
          latitude: 38.8882,
          longitude: -77.0199,
          category: 'museum',
        ),
        PoiModel(
          name: 'United States Capitol',
          description: 'Home of the United States Congress',
          latitude: 38.8899,
          longitude: -77.0091,
          category: 'government',
        ),
      ];

      for (final poi in samplePois) {
        await db.insert(DatabaseConstants.poiTable, poi.toMap());
      }
    }
  }

  Future<List<PoiModel>> getAllPois() async {
    final db = await database;
    final maps = await db.query(DatabaseConstants.poiTable);
    return maps.map((map) => PoiModel.fromMap(map)).toList();
  }

  Future<void> insertPoi(PoiModel poi) async {
    final db = await database;
    await db.insert(DatabaseConstants.poiTable, poi.toMap());
  }
}
