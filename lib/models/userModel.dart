class UserModel{
  static const tableName1 = "UserTable";
  static const String id ='id';
  static const String name = "name";
  static const String email = "Email";
  static const String password = "password";
  static const String age= "age";
  static const String weight = "weight";
  static const String height = "height";
}

class User{
 final int? id;
  final String name;
  final String email;
  final String password;
  final int age;
  final int weight;
  final int height;

  User({
    this.id ,
    required this.email ,
    required this.name ,
    required this.password,
    required this.height ,
    required this.age ,
    required this.weight
});

  User copyWith({
   int? id ,
    String? email ,
    String? name ,
    String? password,
    int? age,
    int? height,
    int? weight
}){
    return User(
        id: id ?? this.id,
        email: email ?? this.email,
        name: name ?? this.name,
        password: password ?? this.password,
      age: age ?? this.age ,
      weight: weight ?? this.weight ,
      height: height ?? this.height
    );
  }


  factory User.fromJson(Map<String , dynamic> json) {
    return User(
        id: json[UserModel.id],
        email: json[UserModel.email],
        name: json[UserModel.name],
        password: json[UserModel.password] ,
      age: json[UserModel.age],
      height: json[UserModel.height],
      weight: json[UserModel.weight]
    );
  }

  Map<String , dynamic> toJson(){
    return {
      UserModel.id: id,
      UserModel.email : email ,
      UserModel.name : name,
      UserModel.password : password,
      UserModel.age : age ,
      UserModel.weight : weight ,
      UserModel.height  : height
    };
  }

}