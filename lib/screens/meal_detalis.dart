import 'package:flutter/material.dart';
import 'package:meal_app/data.dart';
import '../model/meal.dart';

class MealDetalis extends StatelessWidget {
  const MealDetalis({super.key});

  @override
  Widget build(BuildContext context) {
    String id = ModalRoute.of(context)!.settings.arguments as String;
    Meal meal = meals.firstWhere((i) {
      return i.id== id;
    });

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(meal.title),
      ),
      body: Column(
        children: [
          Image.asset(meal.imageUrl),
          SizedBox(height: 20,),
          Container(
            width: 300,
            height: 200,
            color: Colors.teal,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                Text("Title ${meal.title}"),
                Text("salary ${meal.salary}"),
                Text("Time ${meal.time}"),
                Text("description ${meal.description}")
              ],
            ),
          )
        ],
      ),
    );
  }
}
