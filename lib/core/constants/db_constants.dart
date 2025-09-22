class DatabaseConstants {
  static const String databaseName = 'poi_database.db';
  static const int databaseVersion = 1;
  
  // Tables
  static const String poiTable = 'pois';
  
  // Columns
  static const String columnId = 'id';
  static const String columnName = 'name';
  static const String columnDescription = 'description';
  static const String columnLatitude = 'latitude';
  static const String columnLongitude = 'longitude';
  static const String columnCategory = 'category';
}