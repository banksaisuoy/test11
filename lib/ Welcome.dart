import 'package:flutter/material.dart';
import 'FoodMeun.dart';

class WelcomeScreen extends StatelessWidget {
  List<FoodMeun> meun=[
    FoodMeun("กุ้งเผา","500","assets/images/picture1.jpg"),
    FoodMeun("กะเพราหมู","50","assets/images/picture2.jpg"),
    FoodMeun("กุส้มตำ","60","assets/images/picture3.jpg"),
    FoodMeun("ผัดไทย","50","assets/images/picture4.jpg")
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("เลือกเมนู"),
      ),
      body: ListView.builder(
          itemCount: meun.length,
          itemBuilder: (BuildContext context, int index){
          FoodMeun food=meun[index];
          return ListTile(
          leading:Image.asset(food.img),
            title: Text(food.name,style: TextStyle(fontSize: 35),),
            subtitle:  Text("ราคา"+food.price+" บาท"),
            onTap: (){
            print("เลือกเมนู= "+food.name);
            },
          );
          }
      ),
    );
  }
}

