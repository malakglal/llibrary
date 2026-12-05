class Sigupmodel {

  bool statusCode;
  String message;
  Sigupmodel({
    required this.statusCode,
    required this.message,
  });
  factory Sigupmodel.fromJson(Map<String,dynamic>json){
    return Sigupmodel(statusCode: json['statusCode'],message:json['message']);
  }

}