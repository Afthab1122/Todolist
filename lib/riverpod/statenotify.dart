// ignore_for_file: camel_case_types

import 'dart:developer';

import 'package:flutter_application_1/model/urimodel.dart';
import 'package:flutter_application_1/service/todoservice.dart';
import 'package:flutter_riverpod/legacy.dart' show StateNotifier;

class ddd extends StateNotifier<bool> {
  ddd(): super(false);

  // ignore: non_constant_identifier_names
  final Service=Todoservice();

  Future<void>add(String titile,String body )async{
   state=true;
   try {
     await Service.addtodo({'title':titile,'body':body});
   } catch (e) {
     log("$e");
   }
   state =false;
  }
  Future<void>deletee(int id)async{
    // state=true;
    try {
      state=true;
      await Service.deletebody(id);
    } catch (e) {
      log("$e");
      state =false;
    }
    
  }
  Future<void>update(int id,urimodel titile)async{
    state =true;
    try {
      await Service.updatetodo(id, titile);
    } catch (e) {
      log("$e");

    }
    state=false;
  }
  
}