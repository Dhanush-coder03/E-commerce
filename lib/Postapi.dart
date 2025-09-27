import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class post extends StatefulWidget {
  const post({super.key});

  @override
  State<post> createState() => _postState();
}

class _postState extends State<post> {

  TextEditingController title = TextEditingController();
  TextEditingController author = TextEditingController();
  TextEditingController genre = TextEditingController();
  TextEditingController status = TextEditingController();

  Future<dynamic> postdata() async {
    var res = await http.post(
        Uri.parse("http://92.205.109.210:8051/api/create"),
        headers: {
          'Content-Type' : 'application/json; charset=utf-8'
        },
        body: jsonEncode({
          "name":title.text,
          "rollno":author.text,
          "year":genre.text,
          "department":status.text,
        })
    );
    return res.body;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Name"),
          TextFormField(
            controller: title,
            decoration: InputDecoration(
              hintText:"Name",
            ),
          ),
          SizedBox(height: 20,),
          Text("Roll No"),
          TextFormField(
            controller: author,
            decoration: InputDecoration(
              hintText:"Roll No",
            ),
          ),
          SizedBox(height: 20,),
          Text("Year"),
          TextFormField(
            controller: genre,
            decoration: InputDecoration(
              hintText:"Year",
            ),
          ),
          SizedBox(height: 20,),
          Text("Department"),
          TextFormField(
            controller: status,
            decoration: InputDecoration(
              hintText:"Department",
            ),
          ),
          SizedBox(height: 20,),
          Text("Gender"),
          SizedBox(height: 20,),

          ElevatedButton(onPressed: () async {
            var res = await postdata();
            // if(res["message"] == "Record added Successfully"){
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("added successfully")));
            // }
            // else{
            //   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("added failed")));
            // }
          }, child: Text("Save"))
        ],
      ),
    );
  }
}