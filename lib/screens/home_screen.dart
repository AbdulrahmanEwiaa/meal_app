import 'dart:ffi';
import 'package:flutter/material.dart';
import 'package:meal_app/widgets/category_item.dart';
import '../data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green,
          title: Text("Meal App", ),
        ),
        body: ListView.builder(itemBuilder: (context,index){
          return CategoryItem(name:categories[index].name ,image:categories[index].image ,id:categories[index].id ,);
        },itemCount: categories.length,)

    );
  }
}
