class Bookmodel 
{
  List<dynamic>?json;

Bookmodel({required this.json});
  factory Bookmodel.fromJson(List<dynamic>?json){
    return Bookmodel(json:json);
    
    }
}