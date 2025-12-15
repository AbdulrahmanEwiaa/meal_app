import 'package:flutter/material.dart';
class MealItem extends StatelessWidget {
  const MealItem({super.key, required this.image, required this.name, required this.id});
final String image;
final String name;
final String id;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(20),
      width: double.infinity,
      height: 150,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
              width: 130,
              height: 150,
              fit: BoxFit.fill,
              image),
          Text(name,
            style: TextStyle(fontSize: 15,
                fontWeight: FontWeight.bold),),
          IconButton(onPressed: (){
            Navigator.pushNamed(context,"mealDetails",arguments: id );
          }, icon: Icon(Icons.arrow_forward)),
        ],
      ),
      decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(40)
          )
      ),
    );
  }
}
