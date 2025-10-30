import 'package:flutter/material.dart';
import 'package:myth_buster/models/myth.dart';
import 'package:myth_buster/utils/myth_parser.dart';

class MythProvider extends ChangeNotifier{
  List <Myth> _mythList=[];
  List<Myth> get mythList => _mythList;
  Future<void> loadMyth(BuildContext context) async {
    try {
         final jsonString = await DefaultAssetBundle.of(context).loadString('assets/data/myths.json') ;
         final myths = MythParser.parse(jsonString);
         _mythList = myths;

         notifyListeners();


        } catch (e) {

          print('Error loading data:$e');
          
        }
  }
}