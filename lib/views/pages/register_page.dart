import 'package:flutter/material.dart';



class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            //!It will take as much space vertically
            Expanded(child: Container(
              width: double.infinity,
              color: Colors.blueAccent,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                        
                    TextField(
                      decoration: InputDecoration(
                        icon: Icon(Icons.person_2),
                        labelText:'Username',
                        labelStyle: TextStyle(
                          color: Colors.white,
                        ),
                        border: OutlineInputBorder(),
                      ),
                    ),
                    SizedBox(
                      height: 10.0,
                    ),
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        icon:Icon(Icons.password_outlined),
                        labelText:'Password',
                        labelStyle: TextStyle(
                          color: Colors.white,
                        ),
                        border: OutlineInputBorder(),
                      ),
                    ),
                
                    SizedBox(
                      height: 10.0,
                    ),
                        
                    FilledButton(onPressed: (){
                        
                    }, 
                    child: Text(
                      'Register'
                      ),),
                        
                        
                        
                  ],
                ),
              ),
            ),),
          ],
        ),
      ),
    );
  }
}