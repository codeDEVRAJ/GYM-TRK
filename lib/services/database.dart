import 'dart:convert';

import 'package:gym_tracker/models/WotkoutModel.dart';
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
        onCreate: _createDB,
      onConfigure: (db) async{
         await db.execute('PRAGMA foreign_keys = ON');
      }
        );
  }
  Future<Database?> get database async{
    if(_database != null) return _database;
    _database = await _initialiseDB("WorkoutDatabase");
    return _database;
  }
  Future _createDB(Database db , int version) async{
    final idType = "INTEGER PRIMARY KEY AUTOINCREMENT";
    final textType = "TEXT NOT NULL";
    final intType = "INTEGER NOT NULL";
    await db.execute('''
    CREATE TABLE ${UserModel.tableName1}(
    ${UserModel.id} $idType, 
    ${UserModel.name} $textType,
    ${UserModel.email} $textType,
    ${UserModel.password} $textType , 
    ${UserModel.age} $intType , 
    ${UserModel.height} $intType, 
    ${UserModel.weight} $intType
    )
    ''');

    await db.execute('''
    
    CREATE TABLE ${WorkoutModel.tableName2}(
    ${WorkoutModel.id} ${idType},
    ${WorkoutModel.userId} ${intType},
    ${WorkoutModel.date} ${textType},
    ${WorkoutModel.createdAt} ${textType},
    ${WorkoutModel.bodyPart} ${textType},
    ${WorkoutModel.calories} ${textType},
    ${WorkoutModel.protein} ${textType},
    ${WorkoutModel.isSatisfied} ${textType},
    
    FOREIGN KEY (${WorkoutModel.userId}) REFERENCES ${UserModel.tableName1}(${UserModel.id})
    )
    
    ''');
  }
Future<User> InserUser(User user) async{
    final db = await instance.database;
    final id = await db!.insert(UserModel.tableName1, user.toJson());
    return user.copyWith(id: id);
}
  Future<User?> SignUpUser(
      String name,
      String email,
      String password,
      int age,
      int height,
      int weight,
      ) async {
    final newUser = User(
      email: email,
      name: name,
      password: password,
      age: age,
      height: height,
      weight: weight,
    );
    return await InserUser(newUser);
  }

Future<User?> LoginUser(String email , String password) async{
    final db = await instance.database;
    final result = await db!.query(UserModel.tableName1 , where : "${UserModel.email} = ? AND ${UserModel.password} = ?" , whereArgs: [email , password]);
    if(result.isNotEmpty){
      return User.fromJson(result.first);
    }
    return null;
}

Future<bool> isEmailTaken(String email) async{
    final db = await instance.database;
    final result = await db!.query(UserModel.tableName1 , where: "${UserModel.email} = ?" , whereArgs: [email]);
    return result.isNotEmpty;
}
Future<User?> getUserId(int id) async{
    final db = await instance.database;
    final result = await db!.query(UserModel.tableName1 , where: "${UserModel.id} =?" , whereArgs: [id]);
    if(result.isNotEmpty){
      return User.fromJson(result.first);
    }
    return null;
}



Future<workoutM> insertWorkout(workoutM workM) async{
    final db = await instance.database;
    final id = await db!.insert(WorkoutModel.tableName2, workM.toJson());
    return workM.copyWith(id: id);
}
Future<List<workoutM>> getTodaysWorkout(int userID  , String date) async{
    final db = await instance.database;
    final result = await db!.query(WorkoutModel.tableName2 , where: "${WorkoutModel.userId} = ? AND ${WorkoutModel.date} =?" , whereArgs: [userID , date] , orderBy: '${WorkoutModel.createdAt} ASC');
    return result.map((json) => workoutM.fromJson(json)).toList();
    
}
Future<bool> hasWorkoutForDate(int userId , String date) async{
    final db = await instance.database;
    final result = await db!.query(WorkoutModel.tableName2 ,
        where: "${WorkoutModel.userId} = ? AND ${WorkoutModel.date}=?" ,
        whereArgs: [userId , date] );
  return result.isNotEmpty;
}

Future<List<workoutM>> getLast5workot(int userId , String date ) async{
    final db = await instance.database;
    final result = await db!.query(WorkoutModel.tableName2 , where: "${WorkoutModel.userId} =? " , whereArgs: [userId] , orderBy: "${WorkoutModel.date} DESC" , limit: 5);
    return result.map((json) => workoutM.fromJson(json)).toList();
}

Future<List<workoutM>> getWotkoutForMonth(int userId , int month ,int year) async{
    final db = await instance.database;
    final startDate = DateTime(year, month, 1);
    final endDate = DateTime(year, month + 1, 0); // last day of month
    final result = await db!.query(WorkoutModel.tableName2 , where: "${WorkoutModel.userId} = ? AND ${WorkoutModel.date} BETWEEN ? AND ? " , whereArgs: [userId , startDate.toIso8601String() , endDate.toIso8601String()]);
    return result.map((json) => workoutM.fromJson(json)).toList();
}


Future<Map<String , dynamic>> getMonthlyWorkoutSummary(int userId , int month , int year)async{
    final db = await instance.database;
    final startDate = DateTime(year , month ,1);
    final endDate = DateTime(year ,month+1 , 0 );
    final protein = await db!.rawQuery('SELECT SUM(${WorkoutModel.protein}) as TotalProtein FROM ${WorkoutModel.tableName2} WHERE ${WorkoutModel.userId} = ? AND ${WorkoutModel.date} BETWEEN ? AND ?' ,
      [userId , startDate.toIso8601String() , endDate.toIso8601String()]
    );
    final calories = await db.rawQuery('SELECT SUM(${WorkoutModel.calories}) as TotalCalories FROM ${WorkoutModel.tableName2} WHERE ${WorkoutModel.userId} =? AND ${WorkoutModel.date} BETWEEN ? AND ?' ,
    [userId , startDate.toIso8601String() , endDate.toIso8601String()]
    );
    final totalWorkouts = await db.rawQuery('SELECT COUNT(*) as TotalWorkout FROM ${WorkoutModel.tableName2} WHERE ${WorkoutModel.userId} = ? AND ${WorkoutModel.date} BETWEEN ? AND ?' ,
    [userId , startDate.toIso8601String() , endDate.toIso8601String()]
    );
    return({
      'totalProtein' : protein.first['TotalProtein'] ?? 0,
      'totalCalories' : calories.first['TotalCalories'] ?? 0,
      'totalWorkouts' : totalWorkouts.first['TotalWorkout'] ?? 0
    });


}


Future<String?> getMostTrainedBodyPart(int userId , int month , int year) async{
    final db = await instance.database;
    final startDate = DateTime(year , month ,1);
    final endDate = DateTime(year ,month+1 , 0 );
    final result = await db!.rawQuery('SELECT ${WorkoutModel.bodyPart} AS bodyPart , COUNT(*) AS workoutCount  from ${WorkoutModel.tableName2} where ${WorkoutModel.userId} =? AND ${WorkoutModel.date} BETWEEN ? AND ? '
        'GROUP BY ${WorkoutModel.bodyPart} ORDER BY workoutCount DESC LIMIT 1',
    [userId , startDate.toIso8601String() , endDate.toIso8601String()]
    );
    if (result.isNotEmpty) {
      return result.first['bodyPart'] as String;
    }
    return null;
}
  Future<List<workoutM>> getBodyPartTrainedLast7Days(int userId) async {
    final db = await instance.database;

    final endDate = DateTime.now();
    final startDate = endDate.subtract(const Duration(days: 7));

    final result = await db!.query(
      WorkoutModel.tableName2,
      where: '''
      ${WorkoutModel.userId} = ?
      AND ${WorkoutModel.date} BETWEEN ? AND ?
    ''',
      whereArgs: [
        userId,
        startDate.toIso8601String(),
        endDate.toIso8601String(),
      ],
      orderBy: "${WorkoutModel.date} DESC",
    );

    return result.map((json) => workoutM.fromJson(json)).toList();
  }
Future<int> getLast7daysProtein(int userId) async{
    final db = await instance.database;
    final endDate = DateTime.now();
    final startDate = endDate.subtract(Duration(days: 7));
    final result = await db!.rawQuery(
      '''
      SELECT SUM(${WorkoutModel.protein}) AS TotalProtein7Days FROM ${WorkoutModel.tableName2} 
      WHERE ${WorkoutModel.userId} = ? AND ${WorkoutModel.date} BETWEEN ? AND ? 
      ''',
      [userId , startDate.toIso8601String() , endDate.toIso8601String()],

    );
    final value =  result.first['TotalProtein7Days'];
    return (value as int?) ?? 0;
}

}