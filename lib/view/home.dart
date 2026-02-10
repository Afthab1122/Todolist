import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/urimodel.dart';
import 'package:flutter_application_1/riverpod/stateprovider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'
    show ConsumerState, ConsumerStatefulWidget, AsyncValueExtensions;

class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> {
 final TextEditingController _titile = TextEditingController();
  final TextEditingController _body = TextEditingController();
  final TextEditingController _addtitile = TextEditingController();
  final TextEditingController _addbody = TextEditingController();


  @override
  Widget build(BuildContext context) {
    final gettodo = ref.watch(getprovider);
    return Scaffold(
     
      appBar: AppBar(title: Text("get the todo")),
      body: gettodo.when(
        loading: () => Center(child: CircularProgressIndicator()),
        // ignore: non_constant_identifier_names, avoid_types_as_parameter_names
        error: (Error, StackTrace) => Center(child: Text("$Error....")),

        data: (data) {
          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final item = data[index];
              return ListTile(
                title: Text(item.title),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                    _titile.text=item.title;
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text("Edict Todo"),
                              content: Column(
                                children: [
                                  TextField(
                                    controller: _titile,
                                    decoration: InputDecoration(
                                      hintText: "Enter title",
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                  TextField(
                                controller: _body,
                                decoration: InputDecoration(
                                  hintText: "Enter title",
                                  border: OutlineInputBorder(),
                                ),
                              ),
                                ],
                              ),
                              
                              actions: [
                                TextButton(
                                  onPressed: () {Navigator.pop(context);},
                                  child: Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: ()async {
                                    final editeuri=urimodel(
                                      id:item.id, 
                                      title: _titile.text, 
                                      body: _body.text);
                                      await ref.read(riverppp.notifier).update(item.id, editeuri);
                                      _titile.clear();
                                      Navigator.pop(context);
                                  },
                                  child: Text("edite"),
                                ),
                              ],
                            );
                          },
                        );
                      },
                      icon: Icon(Icons.edit),
                    ),
                    SizedBox(width: 10),
                    IconButton(
                      onPressed: () async {
                        await ref.read(riverppp.notifier).deletee(item.id);
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
     
      floatingActionButton: FloatingActionButton(onPressed: () {
         showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                              title: Text("Add Todo"),
                              content: Column(
                                children: [
                                  TextField(
                                    controller: _addtitile,
                                    decoration: InputDecoration(
                                      hintText: "Enter title",
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                  TextField(
                                controller: _addbody,
                                decoration: InputDecoration(
                                  hintText: "Enter title",
                                  border: OutlineInputBorder(),
                                ),
                              ),
                                ],
                              ),
                            actions: [
                              TextButton(onPressed: (){
                                Navigator.pop(context);
                              }, child: Text("cancel")),
                              TextButton(onPressed: ()async{
                                
                                await ref.read(riverppp.notifier).add(_addtitile.text, _addbody.text);
                              }, child: Text("Add"))
                            ],
                            );
                          },
                        );
      })
      );
    
  }
}
