import 'package:flutter/material.dart';
import 'package:test11/login.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("GrandFood"),
      ),
      body: Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            children: [
              Image.asset("assets/images/123.jpg"),
              SizedBox(
                width: double.infinity,
                child:
                ElevatedButton.icon(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(
                      builder: (context){
                        return RegisterScreen();
                      })
                  );
                },
                icon:Icon(Icons.add),
                label: Text("เข้าสู่ระบบ",style: TextStyle(
                    fontSize: 20))
                ),
              ),
              SizedBox(
                width: double.infinity,
                child:
                ElevatedButton.icon(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(
                      builder: (context){
                        return RegisterScreen();
                      })
                  );
                },
                    icon:Icon(Icons.add),
                    label: Text("เข้าสู่ระบบ",style: TextStyle(
                        fontSize: 20))
                ),
              ),
            ],
          ),
      ),

    );
  }
}
