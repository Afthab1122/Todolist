import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_application_1/model/urimodel.dart';

class Todoservice {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://jsonplaceholder.typicode.com",
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      },
    ),
  );
  Future<List<urimodel>> gettodo() async {
    try {
      // ignore: non_constant_identifier_names
      final response = await dio.get("/posts");
      if (response.statusCode == 200) {
        log("${response.data} gggg");
        List<dynamic> data = response.data;
        return data.map((e) => urimodel.fromjson(e)).toList();
      }
      throw ("failde${response.statusCode};;");
    } catch (e) {
      log("feching$e");
      throw Exception("erore$e");
    }
  }

  Future<bool> addtodo( Map<String,dynamic>add) async {
    try {
      
      final response = await dio.post("/posts", data: add);
      if (response.data == 200) {
          log("succeses");
        return true;
      }  log("succeses");
      return false;
    } catch (e) {
      log("kkk$e");
      return false;
    }
  }

  Future<bool> updatetodo(int id, urimodel todo) async {
    try {
      final data = todo.tojson();
      final response = await dio.put("/posts/$id", data: data);
      if (response.data == 200) {
        log("succeses");
        return true;
      }log("succeses");
      return false;
    } catch (e) {
      log("$e");
      
      return false;
    }
  }
  Future<bool>deletebody(int id)async{
    final response=await dio.delete("/posts/$id");
   if(response.statusCode==200){
    log("succeses");
    return true;
    

   }log("succeses");
   return false;
  }
}
