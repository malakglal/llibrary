import 'package:flutter/material.dart';
import 'package:llibrary/Provider/Providerr.dart';
import 'package:provider/provider.dart';

class Search extends StatelessWidget {
    Search({super.key});

  @override
  Widget build(BuildContext context) {
     return Scaffold(
       appBar: AppBar(title:Text("Book Info") ,),

           body:Consumer<Providerr>(builder: 
           (builder,provider,child){
            return Column(
                 children: [
                  TextField(
                    onSubmitted: (value)async {
                     await provider.searchprovider(value);
                    },
                    decoration: InputDecoration(
                      hintText: "search",
                      
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: provider.bookmodell?.json?.length??0,
                      itemBuilder: (context, index) {
                        return Card(
                          elevation: 40,
                          child: ListTile(
                            leading: Image.network(provider.bookmodell!.json![index]['imageUrl']),
                    title: Text(provider.bookmodell!.json![index]['title']),
                    subtitle: Text(provider.bookmodell!.json![index]['description']),
                          ),
                        );
                      },
                    ),
                  )
                 ],
            );
           }
           )

     );
  }
}