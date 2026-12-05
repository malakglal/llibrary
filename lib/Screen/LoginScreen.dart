import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:llibrary/Provider/Providerr.dart';
import 'package:llibrary/Screen/BookScreen.dart';
import 'package:provider/provider.dart';
class Loginscreen extends StatelessWidget {
    Loginscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final keyy=GlobalKey<FormState>();
 
      TextEditingController emailcontroller=TextEditingController();
        TextEditingController passwordcontroller=TextEditingController();
    return Scaffold
    (
      body:SingleChildScrollView(
        child:Column(
          children: [
            Column(
              children: [
                 Icon(Icons.login,size: 70,),
                 Text("Login")

              ],
            ),

             Consumer<Providerr>(
              builder: (builder,provider,child){
                return Form(
                  key:keyy,
                  child: Column(
                    children: [
                   
                      SizedBox(height: 30,),
                       TextFormField(
                       controller: emailcontroller,
                       decoration: InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(40)
                        )
                       ),
                        validator: (value) {
                         if(value==null||value.trim().isEmpty){
                          return "invalid";
                         }
                         return null;
                       },
                      ),
                      SizedBox(height: 30,),
                       TextFormField(
                       controller: passwordcontroller,
                       decoration: InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(40)
                        )
                       ),
                        validator: (value) {
                         if(value==null||value.trim().isEmpty){
                          return "invalid";
                         }
                         return null;
                       },
                      ),
                      ElevatedButton(onPressed: ()async{
                               if(keyy.currentState!.validate()){
                                  await provider.loginprovider( email: emailcontroller.text, password: passwordcontroller.text);
                                    if(provider.loginmodell?.statusCode==true){
                                      Navigator.push(context,MaterialPageRoute(builder: 
                                      (context)=>Bookscreen()
                                      ));
                                    } 
                               }
                      }
                      , child: Text("Log In"))
                    ],
                  ),
                  
              
                );
              }

             )
          ],
        )
      )

    );
  }
}