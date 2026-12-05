import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:llibrary/Provider/Providerr.dart';
import 'package:llibrary/Screen/BookScreen.dart';
import 'package:llibrary/Screen/LoginScreen.dart';
import 'package:provider/provider.dart';
class Signupscreen extends StatelessWidget {
    Signupscreen({super.key});

  @override
  Widget build(BuildContext context) {
    final keyy=GlobalKey<FormState>();
    TextEditingController namecontroller=TextEditingController();
      TextEditingController emailcontroller=TextEditingController();
        TextEditingController passwordcontroller=TextEditingController();
    return Scaffold
    (
      body:SingleChildScrollView(
        child:Column(
          children: [
            Column(
              children: [
                 Icon(Icons.app_registration,size: 70,),
                 Text("Register")

              ],
            ),

             Consumer<Providerr>(
              builder: (builder,provider,child){
                return Form(
                  key:keyy,
                  child: Column(
                    children: [
                      TextFormField(
                       controller: namecontroller,
                       decoration: InputDecoration(
                        labelText: "UserName",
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
                      ElevatedButton(onPressed: (){
                               if(keyy.currentState!.validate()){
                                    provider.signprovider(name: namecontroller.text, email: emailcontroller.text, password: passwordcontroller.text);
                                    if(provider.sigupmodell?.statusCode==true){
                                      Navigator.push(context,MaterialPageRoute(builder: 
                                      (context)=>Bookscreen()
                                      ));
                                    }
                               }
                      }
                      , child: Text("Sign Up")),
                      SizedBox(height: 70,),

                    ],
                  ),
                  
              
                );
              }

             ),
               SizedBox(height: 70,),
                   
             Row(
             mainAxisAlignment: MainAxisAlignment.center,
             
               children: [
                 Text("Already have acc?"),
                 TextButton(onPressed: (){
                           
                           Navigator.push(context,MaterialPageRoute(builder: 
                                          (context)=>Loginscreen()
                                          ));
                 }
                 , child: Text("Log In")),
               ],
             )
          ],
        )
      )

    );
  }
}