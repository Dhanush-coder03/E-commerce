import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;

class save extends StatefulWidget {
  const save({super.key});

  @override
  State<save> createState() => _saveState();
}

class _saveState extends State<save> {

  TextEditingController title = TextEditingController();
  TextEditingController author = TextEditingController();
  TextEditingController genre = TextEditingController();
  TextEditingController status = TextEditingController();
  
  Future<dynamic> postdata1() async{
    var res = await http.post(
        Uri.parse("http://92.205.109.210:8051/library/create"),
      headers: {
          'Content-Type':'application/json; charset=utf-8'
      },
      body: jsonEncode(
            {
              "title":title.text,
              "author":author.text,
              "genre":genre.text,
              "availabilityStatus":status.text
            }
      )
    );
    return res.body;
    
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        title: Text("Library Management"),
      ),
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(height: 100,),
              Container(
                height: 350,
                width: 350,
                decoration: BoxDecoration(
                  color: Colors.grey[400],
                  borderRadius: BorderRadius.circular(30)
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          controller: title,
                          decoration: InputDecoration(
                            labelText: "Title",
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          controller: author,
                          decoration: InputDecoration(
                            labelText: "Author",
                            border: OutlineInputBorder()
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          controller: genre,
                          decoration: InputDecoration(
                            labelText: "Genre",
                            border: OutlineInputBorder()
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextFormField(
                          controller: status,
                          decoration: InputDecoration(
                            labelText: "Available Status",
                            border: OutlineInputBorder()
                          ),
                        ),
                      ),
                      SizedBox(height: 20,),
                      ElevatedButton(onPressed: () async {
                        var res = await postdata1();
                        {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Saved ")));
                        }
                      }, child: Text("Update"))
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
