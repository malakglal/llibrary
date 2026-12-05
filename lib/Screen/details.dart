import 'package:flutter/material.dart';

class Details extends StatelessWidget {
    Details({super.key,
    required this.title,
    required this.description,
    required this.imageUrl
    });
    String title;
    String description;
    String imageUrl;
  @override
  Widget build(BuildContext context) {

    return Scaffold(
       appBar: AppBar(title:Center(child: Text("Search")) ,),

      body:Column(
         children: [
          Card(
            elevation: 50,
            color: Colors.purpleAccent,
            child: Column(
              children: [
                Text(title),
                Text(description),
                Image.network(imageUrl)
              ],
            ),
          )
         ],
      )
    );
  }
}