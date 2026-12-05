import 'package:flutter/material.dart';
import 'package:llibrary/Models/BookModel.dart';
import 'package:llibrary/Models/LoginModel.dart';
import 'package:llibrary/Models/SigupModel.dart';
import 'package:llibrary/Service/BookService.dart';
import 'package:llibrary/Service/LoginService.dart';
import 'package:llibrary/Service/Signupservice.dart';

class Providerr extends ChangeNotifier{

  Sigupmodel?sigupmodell;
  Loginmodel?loginmodell;
Bookmodel?bookmodel;
Bookmodel?bookmodell;
 //signup

  Future<void>signprovider({
         required String name,
      required String email,
          required String password,
  })async{
      try{
             sigupmodell=await Signupservice.signupdata(name: name, email: email, password: password);
             notifyListeners();

      }catch(m){
        throw Exception(m.toString());
      }
  }

    //login

      Future<void>loginprovider({
       
      required String email,
          required String password,
  })async{
      try{
             loginmodell=await Loginservice.logindata( email: email, password: password);
             notifyListeners();

      }catch(m){
        throw Exception(m.toString());
      }
  }

   ///get
   ///
   
      Future<void>bookprovider()async{
      try{
             bookmodel=await Bookservice.bookdata();
             notifyListeners();
      }catch(m){
        throw Exception(m.toString());
      }
  }

  
      Future<void>searchprovider(String title)async{
      try{
             bookmodell=await Bookservice.searchdata(title);
             notifyListeners();
      }catch(m){
        throw Exception(m.toString());
      }
  }

}