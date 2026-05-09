import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/pages/bottomnav.dart';
import 'package:food_delivery/pages/forgotpassword.dart';
import 'package:food_delivery/pages/signup.dart';
import 'package:food_delivery/widget/widget_support.dart';

import '../service/shared_pref.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {

  String email="", password="";

  TextEditingController useremailcontroller = new TextEditingController();
  TextEditingController userpasswordcontroller = new TextEditingController();

  final _formkey = GlobalKey<FormState>();

  userLogin() async{
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) =>
          BottomNav(),));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text("Welcome Back,", style: TextStyle(fontSize: 20)),
        ),
      );

    } on FirebaseException catch(e) {
      if(e.code=='user-not-found') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
              "No user Found for that Email",
              style: TextStyle(fontSize: 18,color: Colors.black),
            )));
      }
      else if(e.code=='wrong-password') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text(
              "Wrong Password Provided by User",
              style: TextStyle(fontSize: 18,color: Colors.black),
            )));
      }
    }
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          child: Stack(
            children: [
              Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height/2.5,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                    Color(0xFFff5c30),
                    Color(0xFFe74b1a)]),
                ),
              ),
              Container(
                margin: EdgeInsets.only(top: MediaQuery.of(context).size
                    .height/3),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height/2,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(30),
                      topRight: Radius.circular(30)),
                ),
                child: Text(""),
              ),
              Container(
                margin: EdgeInsets.only(top: 60.0,left: 20.0,right: 20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Center(
                      child: Image.asset("images/logo.png",width: MediaQuery.of(context)
                          .size.width/1.5,fit: BoxFit.cover,),
                    ),
                    SizedBox(height: 50.0,),
                    Material(
                      elevation: 5.0,
                        borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: EdgeInsets.only(left: 20,right: 20),
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height/2,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Form(
                          key: _formkey,
                          child: Column(
                            children: [
                              SizedBox(height: 30.0,),
                              Text("Login",style: AppWidget.HeadlineTextFeildStyle
                                (),),
                              SizedBox(height: 30.0,),
                              TextFormField(
                                controller: useremailcontroller,
                                validator: (value){
                                  if(value==null || value.isEmpty) {
                                    return 'Please Enter E-mail';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Email",
                                  hintStyle: AppWidget.semiBoldTextFeildStyle(),
                                  prefixIcon: Icon(Icons.email_outlined),
                                ),
                              ),
                              SizedBox(height: 30,),
                              TextFormField(
                                controller: userpasswordcontroller,
                                validator: (value){
                                  if(value==null || value.isEmpty) {
                                    return 'Please Enter Password';
                                  }
                                  return null;
                                },
                                obscureText: true,
                                decoration: InputDecoration(
                                  hintText: "Password",
                                  hintStyle: AppWidget.semiBoldTextFeildStyle(),
                                  prefixIcon: Icon(Icons.password_outlined),
                                ),
                              ),
                              SizedBox(height: 20.0,),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute
                                    (builder: (context) => ForgotPassword(),));
                                },
                                child: Container(
                                  alignment: Alignment.topRight,
                                    child: Text("Forgot Password?",style: AppWidget
                                        .semiBoldTextFeildStyle(),)
                                ),
                              ),
                              SizedBox(height: 80.0,),
                              GestureDetector(
                                onTap: (){
                                  if(_formkey.currentState!.validate()) {
                                    setState(() {
                                      email=useremailcontroller.text;password=userpasswordcontroller.text;
                                    });
                                  }
                                  userLogin();
                                },
                                child: Material(
                                  elevation: 5.0,
                                  borderRadius: BorderRadius.circular(20),
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 8.0),
                                    width: 200,
                                    decoration: BoxDecoration(
                                      color: Color(0xffff5722),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "LOGIN",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontFamily: "Poppins1",
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 70,),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder:
                            (context) => SignUp(),));
                      },
                      child: Text("Don't have an account? Sign up",style: AppWidget
                          .semiBoldTextFeildStyle(),),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
