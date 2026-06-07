import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/flashcard_provider.dart';
import 'home_screen.dart';




class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

final fistnameController=TextEditingController();
final lastnameController=TextEditingController();
final emailController=TextEditingController();
final passwordController=TextEditingController();
final formkey=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        title: Text("Login",style: TextStyle(fontSize: 24, color: Colors.white),),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,
            children: [
              Center(
                  child: Text('Login Page',style: TextStyle(fontSize: 30, backgroundColor: Colors.lightBlueAccent, color: Colors.white),)),
              SizedBox(height: 20,),
               TextFormField(
                 validator: (value){
                   if(value==null||value.isEmpty){
                     return'Please enter your first name';
                   }return null;
                 },
                  controller:fistnameController,
                  obscureText: false,
                  decoration: InputDecoration(

                    focusedBorder:OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(
                        color: Colors.lightBlueAccent,
                      )
                    ),
                    labelText: "First Name",
                    hintText: 'Enter your first name',
                    suffixIcon: Icon(Icons.drive_file_rename_outline, color: Colors.lightBlueAccent,),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                ),
              SizedBox(height: 10,),
              TextFormField(
                validator: (value){
                  if(value==null||value.isEmpty){
                    return'Please enter your last name';
                  }return null;
                },
                controller: lastnameController,
                obscureText: false,
                decoration: InputDecoration(

                  focusedBorder:OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(
                        color: Colors.lightBlueAccent,
                      )
                  ),
                  labelText: "Last Name",
                  hintText: 'Enter your last Name',
                  suffixIcon: Icon(Icons.drive_file_rename_outline, color: Colors.lightBlueAccent,),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                validator: (value){
                  if(value==null||value.isEmpty){
                    return'Please enter your email';
                  }return null;
                },
                controller: emailController,
                obscureText: false,
                decoration: InputDecoration(

                  focusedBorder:OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(
                        color: Colors.lightBlueAccent,
                      )
                  ),
                  labelText: "Email",
                  hintText: 'Enter your email',
                  suffixIcon: Icon(Icons.email, color: Colors.lightBlueAccent,),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),
              SizedBox(height: 10,),
              TextFormField(
                validator: (value){
                  if(value==null||value.isEmpty){
                    return'Please enter your password';
                  }return null;
                },
                controller:passwordController,
                obscureText: true,
                decoration: InputDecoration(

                  focusedBorder:OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(
                        color: Colors.lightBlueAccent,
                      )
                  ),
                  labelText: "Password",
                  hintText: 'Enter your password',
                  suffixIcon: Icon(Icons.password_sharp, color: Colors.lightBlueAccent,),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                  ),
                ),
              ),


              SizedBox(height: 20),

              ElevatedButton(

       onPressed: () async {
         if (formkey.currentState!.validate()) {
           if (fistnameController.text.isEmpty) {
             return;
           }

           await Provider.of<QuizProvider>(
             context,
             listen: false,
           ).login(fistnameController.text);

           Navigator.pushReplacement(
             context,
             MaterialPageRoute(
               builder: (_) => HomeScreen(),
             ),
           );
         }
       }, child: Text('Login'),
),

            ],
          ),
        ),
      ),
    );
  }
}