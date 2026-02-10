class urimodel {
  int id;
  String title;
  String body;

  urimodel({
    required this.id,
    required this.title,
    required this.body
  });

    factory urimodel.fromjson(Map<String,dynamic>json){
       return urimodel(
        id: json["id"], 
        title: json["title"], 
        body: json["body"]);
  }

  Map<String,dynamic>tojson(){
    return{
   "title": title,   
   "body": body
    };
  }
}