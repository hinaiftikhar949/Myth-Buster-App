import 'package:flutter/material.dart';
import 'package:myth_buster/models/myth.dart';

class MythDetails extends StatelessWidget {
  const MythDetails (
  {  super.key,
   required this.myth, 
   });
  final Myth myth;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title:Text('Myth Details'),
          ),

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
             // const SizedBox(height: 20),
                Card(
              child: ExpansionTile(
               tilePadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8), 
               childrenPadding: EdgeInsets.symmetric(vertical: 8),
                   title:Text(myth.title),
                   leading: CircleAvatar(
                   backgroundImage: NetworkImage(myth.images[0]),
                   ),
                   children: [
                     Container(
                           alignment: Alignment.centerLeft,
                           padding: EdgeInsets.only(left: 75),
                           child: Column(
              children: [
                RichText(text: TextSpan(
                  style: DefaultTextStyle.of(context).style,
                 children: [
                  TextSpan(
                    text: "Truth:\n",
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0293F7)
                    )
                    
                  ),
                  TextSpan(
                    text: myth.truth,
                    style: Theme.of(context).textTheme.bodyLarge
                  ),
                  
                 ], 
                )
                )
              ],
              
               
              
              
              ),
               ) ,
                ],
                )
            ),
            SizedBox(height: 20,),
          Center(
            child: Text("Related Images",
             
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: Color(0xFF0293F7))
              
            ),
          ),
           SizedBox(
            height:200 ,
            width:double.infinity,
            child: ListView.builder(
              itemCount:myth.images.length ,
              scrollDirection: Axis.horizontal,
              itemBuilder:(context,index){
               return Card(
                elevation: 4.0,
                child: Image.network(myth.images[index],
                fit: BoxFit.cover,)
              
               );
            }
            ),
            )
          
           
            ],
           
          
            
          ),
    );
  }
}