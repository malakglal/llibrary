import'package:dio/dio.dart';
import 'package:llibrary/Models/SigupModel.dart';

class Signupservice {
  static  Dio dio=Dio();
    
    static Future<Sigupmodel>signupdata({
      required String name,
      required String email,
          required String password,
    })async{
      try{
         Response res=await dio.post('https://librarysystemflutterteam.runasp.net/api/Registration/SignUp',data:{
          "name":name,
          "email":email,
          "password":password,
         });
         return Sigupmodel.fromJson(res.data);
      }catch(m){
        throw Exception(m.toString());
      }
    }
}