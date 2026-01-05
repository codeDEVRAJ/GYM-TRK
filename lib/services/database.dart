import 'package:gym_tracker/models/userModel.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
class WorkoutDatabase{
  static final WorkoutDatabase instance = WorkoutDatabase.init();
  static Database? _database;
  WorkoutDatabase.init();

  Future<Database> _initialiseDB( String filePath) async{
    final dbPath = await getDatabasesPath();
    final path = join(dbPath , filePath);
    return await openDatabase(
        path,
        version: 1,
        onCreate: _createDB
        );
  }
  Future<Database?> get database async{
    if(_database != null) return _database;
    _database = await _initialiseDB("WorkoutDatabase");
    return _database;
  }
  Future _createDB(Database db , int version) async{
    final idType = "INTEGER PRIMARY KEY";
    final textType = "TEXT NOT NULL";
    final intType = "INTEGER NOT NULL";
    await db.execute('''
    CREATE TABLE ${UserModel.tableName}(
    ${UserModel.id} $idType, 
    ${UserModel.name} $textType,
    ${UserModel.email} $textType,
    ${UserModel.password} $textType
    )
    ''');
  }



}