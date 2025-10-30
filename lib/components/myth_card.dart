import 'package:flutter/material.dart';
import 'package:myth_buster/models/myth.dart';
import 'package:myth_buster/screens/myth_details.dart';

class MythCard extends StatelessWidget {
  const MythCard( {
    super.key,
    required this.myth,
    required this.truth,
  });

  final Myth myth;
  final String truth;

  @override
  Widget build(BuildContext context) {
    return Card(
     child: ExpansionTile(
       tilePadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12), 
       childrenPadding: EdgeInsets.symmetric(vertical: 12),
       title: Text(myth.title),
       leading: CircleAvatar(
        backgroundImage: NetworkImage(myth.images[0]),
       ),
       children: [
         Container(
           alignment: Alignment.center,
           padding: EdgeInsets.only(left: 75),
           child: Column(
             
             children: [
               RichText(text: TextSpan(
                 style: DefaultTextStyle.of(context).style,
                 children: [
                   TextSpan(
                     text: "Description:\n",
                     style: Theme.of(context).textTheme.labelLarge?.copyWith(
                     fontWeight: FontWeight.bold
                     )
                     ),
                   TextSpan(
                       text: myth.description
                   )
                 ]
               )
               ),
         
               Container(
                 alignment: Alignment.bottomRight,
                 padding:EdgeInsets.only(right:75),
                 child: SizedBox(
                   width: 70,
                   child: TextButton(
                     onPressed: (){
                       Navigator.push(
                         context,
                          MaterialPageRoute(
                           builder:(context) => MythDetails(myth: myth,)
                           )
                           );
                     },
                     style: ButtonStyle(
                       backgroundColor:WidgetStateProperty.all(
                              Color(0xFF0293F7).withAlpha(50)),
                         shape: WidgetStateProperty.all(
                         RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)
                         )
                         ) 
                          ),
                    child: Text('Truth',
                    style: TextStyle(color: Color(0xFF0293F7)),)
                    ),
                 ),
               )
             ],
         
           ),
         )
       ],
       ),
    );
  }
}


