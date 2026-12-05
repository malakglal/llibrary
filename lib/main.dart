 import 'package:flutter/material.dart';
import 'package:llibrary/Provider/Providerr.dart';
import 'package:llibrary/Screen/SignUpscreen.dart';

import 'package:provider/provider.dart';
void main()  {
     
     WidgetsFlutterBinding.ensureInitialized();

  runApp( 
       ChangeNotifierProvider(create: 
       (context)=>Providerr(),
        child:  MyApp()
       )
    
 
    );
}

 class MyApp extends StatelessWidget {
    MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:Signupscreen()
    );
  }
}