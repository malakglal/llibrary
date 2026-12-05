import'package:dio/dio.dart';
import 'package:llibrary/Models/BookModel.dart';

class Bookservice {
  static  Dio dio=Dio();
  
    static Future<Bookmodel>bookdata()async{
      try{
        
         Response res=await dio.get('https://librarysystemflutterteam.runasp.net/api/Book/GetBooks');
         return Bookmodel.fromJson(res.data);
      }catch(m){
        throw Exception(m.toString());
      }
    }

static Future<Bookmodel>searchdata(String title)async{
      try{
        
         Response res=await dio.get('https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$title');
         return Bookmodel.fromJson(res.data);
      }catch(m){
        throw Exception(m.toString());
      }
    }



}