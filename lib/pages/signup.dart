import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food_delivery/pages/bottomnav.dart';
import 'package:food_delivery/pages/home.dart';
import 'package:food_delivery/pages/login.dart';
import 'package:food_delivery/service/database.dart';
import 'package:food_delivery/service/shared_pref.dart';
import 'package:food_delivery/widget/widget_support.dart';
import 'package:random_string/random_string.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  String email="",password="",name="";

  TextEditingController namecontroller = new TextEditingController();
  TextEditingController passwordcontroller = new TextEditingController();
  TextEditingController emailcontroller = new TextEditingController();

  final _formkey = GlobalKey<FormState>();

  Future<void> registration() async{
    if (password.isNotEmpty) {
      try{
        UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password);

        // Use Firebase UID instead of random ID
        // String id = userCredential.user!.uid;
        String id = randomAlphaNumeric(10);

        // Save user data in Firebase Firestore
        Map<String, dynamic> addUserInfo = {
          "Name": namecontroller.text,
          "Email": emailcontroller.text,
          "Wallet": "0",
          "Id": id,
        };
        await DatabaseMethods().addUserDetail(addUserInfo, id);

        // Save user data in SharedPreferences
        await SharedPreferenceHelper().saveUserId(id);
        await SharedPreferenceHelper().saveUserName(namecontroller.text);
        await SharedPreferenceHelper().saveUserEmail(emailcontroller.text);
        await SharedPreferenceHelper().saveUserWallet('0');

        // Debugging: Print stored values
        print("Saved User ID: ${await SharedPreferenceHelper().getUserId()}");
        print("Saved User Name: ${await SharedPreferenceHelper().getUserName()}");
        print("Saved User Email: ${await SharedPreferenceHelper().getUserEmail()}");
        print("Saved User Wallet: ${await SharedPreferenceHelper().getUserWallet()}");

        // Navigate to BottomNav
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => BottomNav()));

        // Show success message
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.redAccent,
            content: Text("Registered Successfully", style: TextStyle(fontSize: 20)),
          ),
        );


      } on FirebaseException catch(e) {
        if(e.code=='weak-password') {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.orangeAccent,content: Text
            ("Password Provided is too Weak",style: TextStyle(fontSize: 18,),)
            ,));
        }
        else if(e.code=="email-already-in-use") {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            backgroundColor: Colors.orangeAccent,
            content: Text
            ("Account Already exsists",style: TextStyle(fontSize: 18,),)));
        }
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
                        height: MediaQuery.of(context).size.height/1.8,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Form(
                          key: _formkey,
                          child: Column(
                            children: [
                              SizedBox(height: 30.0,),
                              Text("Sign Up",style: AppWidget.HeadlineTextFeildStyle
                                (),),
                              SizedBox(height: 30.0,),
                              TextFormField(
                                controller: namecontroller,
                                validator: (value){
                                  if(value==null || value.isEmpty) {
                                    return 'Please Enter Name';
                                  }
                                  return null;
                                },
                                decoration: InputDecoration(
                                  hintText: "Name",
                                  hintStyle: AppWidget.semiBoldTextFeildStyle(),
                                  prefixIcon: Icon(Icons.person_outlined),
                                ),
                              ),
                              SizedBox(height: 30,),
                              TextFormField(
                                controller: emailcontroller,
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
                                controller: passwordcontroller,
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
                              SizedBox(height: 80.0,),
                              GestureDetector(
                                onTap: () async{
                                  if(_formkey.currentState!.validate()) {
                                    setState(() {
                                      email=emailcontroller.text;
                                      name=namecontroller.text;
                                      password=passwordcontroller.text;
                                    });
                                    await registration();
                                  }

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
                                        "SIGN UP",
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
                            (context) => LogIn(),));
                      },
                      child: Text("Already have an account? Login",style: AppWidget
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
