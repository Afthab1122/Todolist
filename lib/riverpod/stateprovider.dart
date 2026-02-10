
import 'package:flutter_application_1/model/urimodel.dart';
import 'package:flutter_application_1/riverpod/statenotify.dart';
import 'package:flutter_application_1/service/todoservice.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' show Provider, FutureProvider;
import 'package:flutter_riverpod/legacy.dart' show StateNotifierProvider;

final serciceprovider = Provider<Todoservice>((ref) {
  return Todoservice();
});

final getprovider = FutureProvider<List<urimodel>>((ref) async {
  final data = ref.watch(serciceprovider);
  return data.gettodo();
  
  
});
final riverppp = StateNotifierProvider<ddd,bool >((ref) {
    return ddd();
  });