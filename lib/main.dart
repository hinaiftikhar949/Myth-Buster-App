import 'package:flutter/material.dart';
import 'package:myth_buster/components/myth_card.dart';
import 'package:myth_buster/screens/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:myth_buster/providers/myth_provider.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create:(context)=>MythProvider(),
    child:const MyApp()
    ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Myth Buster',
      theme: ThemeData(
        
        colorScheme:  ColorScheme.fromSeed(seedColor:Color(0xFF0293F7) , 
),
        appBarTheme: AppBarTheme(
        backgroundColor: Color(0xFF0293F7).withAlpha(204), 
        foregroundColor: Colors.white,    
        elevation: 4,                       
  ),
      ),
      home: const SplashScreen(),
    );
  }
}
class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
@override
  void initState() {
    Provider.of<MythProvider>(context, listen: false).loadMyth(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) { 
    final mythData=Provider.of<MythProvider>(context);
    return  Scaffold(
      appBar: AppBar(
        title: const Text( "Myth Buster"),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: mythData.mythList.length,
          itemBuilder: (context,index){
            final myth = mythData.mythList[index];
           return MythCard(myth: myth,
            truth: myth.truth
            );

           }
           ),
      ),
    );
  }
}

