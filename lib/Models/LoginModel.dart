class Loginmodel {

  bool statusCode;
  String message;
  Map<String,dynamic>?user;
  Loginmodel({
    required this.statusCode,
    required this.message,
    required this.user
  });
  factory Loginmodel.fromJson(Map<String,dynamic>json){
    return Loginmodel(statusCode: json['statusCode'],message:json['message'],user:json['user']);
  }

}