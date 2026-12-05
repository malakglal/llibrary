import 'package:flutter/material.dart';
import 'package:llibrary/Provider/Providerr.dart';
import 'package:llibrary/Screen/details.dart';
import 'package:llibrary/Screen/search.dart';
import 'package:provider/provider.dart';

class Bookscreen extends StatelessWidget {
    Bookscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Book Shop'),
          actions: [
            IconButton(onPressed: (){
                   Navigator.push(context, MaterialPageRoute(builder: 
                   (context)=>Search()
                   ));
            }
            , icon: Icon(Icons.search))
          ],
        ),
        body:Consumer<Providerr>(builder: 
         (builder,provider,child){
          final j=provider.bookmodel?.json;
          if(j==null){
            provider.bookprovider();
          }
          return ListView.builder(
            itemCount: provider.bookmodel?.json?.length??0,
            itemBuilder: (context, index) {
              return  GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: 
                  (context)=>Details(title: provider.bookmodel!.json![index]['title'], description:provider.bookmodel!.json![index]['description'], imageUrl: provider.bookmodel!.json![index]['imageUrl'])
                  ));
                },
               child:  Card(
                elevation: 40,
                child: ListTile(
                  leading: Image.network(provider.bookmodel!.json![index]['imageUrl']),
                  title: Text(provider.bookmodel!.json![index]['title']),
                  subtitle: Text(provider.bookmodel!.json![index]['description']),
                ),
              )
              );
            },
          
          );
         }
        )
    );
  }
}