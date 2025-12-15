import 'package:flutter/material.dart';
class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.name,required this.image,required this.id});
  final String name;
  final String image;
  final String id;

  @override
  Widget build(BuildContext context) {
    return (
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: InkWell(
              onTap: (){
                Navigator.pushNamed(context, "mealScreen",arguments: {
                  "id":id,
                  "name":name
                });
              },
              child: Container(
                alignment: Alignment.bottomCenter,
                width: double.infinity,
                height: 200,
                child: Container(
                    decoration: BoxDecoration(
                        image: DecorationImage(
                            fit: BoxFit.fill,
                            image: AssetImage(image))
                    ),
                    color: Colors.green,
                    width: double.infinity,
                    height: 40,
                    child: Text(
                      textAlign: TextAlign.center,
                      name,style: TextStyle(fontSize: 30,
                        color: Colors.yellow,fontWeight: FontWeight.bold),)),

              ),
            ),
          ),
        ));
  }
}
