import 'dart:convert';

import 'package:myth_buster/models/myth.dart';

class MythParser {
  static List<Myth> parse(String jsonString){
  final List<dynamic> parsedJsonList= json.decode(jsonString);
    return parsedJsonList.map(
     (jsonItem)=>Myth.fromJson(
      jsonItem as Map<String,dynamic>)).toList();
    
    
    

  }
  
}