import'package:dio/dio.dart';
import 'package:llibrary/Models/LoginModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
 

class Loginservice {
  static  Dio dio=Dio();
    static late SharedPreferences h;
    static Future<Loginmodel>logindata({
     
      required String email,
          required String password,
    })async{
      try{
        h=await SharedPreferences.getInstance();
         Response res=await dio.post('https://librarysystemflutterteam.runasp.net/api/Registration/SignIn',data:{
          
          "email":email,
          "password":password,
         });
            if(res.data['status']==true){
             await h.setString("token", res.data['data']['token']);
            }
         return Loginmodel.fromJson(res.data);
      }catch(m){
        throw Exception(m.toString());
      }
    }
}