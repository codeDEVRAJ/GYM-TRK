class UserModel{
  static const tableName1 = "UserTable";
  static const String id ='id';
  static const String name = "name";
  static const String email = "Email";
  static const String password = "password";
}

class User{
 final int? id;
  final String name;
  final String email;
  final String password;

  User({
    this.id ,
    required this.email ,
    required this.name ,
    required this.password
});

  User copyWith({
   int? id ,
    String? email ,
    String? name ,
    String? password
}){
    return User(
        id: id ?? this.id,
        email: email ?? this.email,
        name: name ?? this.email,
        password: password ?? this.password
    );
  }


  factory User.fromJson(Map<String , dynamic> json) {
    return User(
        id: json[UserModel.id],
        email: json[UserModel.email],
        name: json[UserModel.name],
        password: json[UserModel.password]
    );
  }

  Map<String , dynamic> toJson(){
    return {
      UserModel.id: id,
      UserModel.email : email ,
      UserModel.name : name,
      UserModel.password : password
    };
  }

}