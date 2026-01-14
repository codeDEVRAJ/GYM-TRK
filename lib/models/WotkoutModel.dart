class WorkoutModel{
  static const String tableName2 = "WorkoutClass";
  static const String id = "id";
  static const String userId = "userId";
  static const String bodyPart = "bodyPart";
  static const String date  = "date";
  static const String calories = "calories";
  static const String protein = "protein";
  static const String isSatisfied ="isSatisfied";
  static const String createdAt = "createdAt";
}

class workoutM{
final int? id;
final int userId;
final String bodyPart;
final String calories;
final String date;
final String protein;
final bool isSatisfied;
final String createdAt;

workoutM({
  this.id ,
  required this.userId ,
  required this.date ,
  required this.createdAt ,
  required this.bodyPart ,
  required this.calories ,
  required this.isSatisfied ,
  required this.protein
});
workoutM copyWith({
  int? id ,
  int? userId ,
  String? date ,
  String ? bodypart,
  String? createdAt,
  String? protein,
  String? calories,
  bool? isSatisfied
}){
  return workoutM(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      bodyPart: bodyPart ?? this.bodyPart,
      calories: calories ?? this.calories,
      isSatisfied: isSatisfied ?? this.isSatisfied,
      protein: protein ?? this.protein
  );
}

factory workoutM.fromJson(Map<String , dynamic> json) {
  return workoutM(
    id: json[WorkoutModel.id],
      userId: json[WorkoutModel.userId],
      date: json[WorkoutModel.date],
      createdAt: json[WorkoutModel.createdAt],
      bodyPart: json[WorkoutModel.bodyPart],
      calories: json[WorkoutModel.calories],
      isSatisfied: (json['is_satisfied'] as int?) == 1 || json['is_satisfied'] == true,
      protein: json[WorkoutModel.protein]
  );
}

Map<String , dynamic> toJson() {
  return {
    WorkoutModel.id :id,
    WorkoutModel.userId : userId,
    WorkoutModel.protein : protein ,
    WorkoutModel.isSatisfied : isSatisfied ? 1 : 0,
    WorkoutModel.calories : calories ,
    WorkoutModel.bodyPart : bodyPart ,
    WorkoutModel.createdAt : createdAt ,
    WorkoutModel.date : date

  };
}

}