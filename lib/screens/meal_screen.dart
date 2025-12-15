import 'package:flutter/material.dart';
import 'package:meal_app/model/meal.dart';
import 'package:meal_app/data.dart';
import 'package:meal_app/widgets/meal_item.dart';
class MealScreen extends StatelessWidget {
  const MealScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Map<String,dynamic> data = ModalRoute.of(context)!.settings.arguments as Map<String,dynamic>;
    String id = data["id"];
    List<Meal> mealFilter = meals.where((i){
      return i.categoryNumber == id;
    }).toList();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(data["name"] ),
      ),
      body:
        ListView.builder(itemBuilder: (context,index){

          return MealItem(image: mealFilter[index].imageUrl,
                          name: mealFilter[index].title,
                           id: mealFilter[index].id);

        },itemCount: mealFilter.length,)
    );
  }
}
