import 'package:assignment/Loginfile.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
class Signupfile extends StatefulWidget {
  const Signupfile({super.key});

  @override
  State<Signupfile> createState() => _SignupfileState();
}

class _SignupfileState extends State<Signupfile> {
  bool _obsecurepassword=true;
  bool _obsecureconfirmpassword=true;
  final TextEditingController _controlname=TextEditingController();
  final TextEditingController _controlcall=TextEditingController();
  final TextEditingController _controlemail=TextEditingController();
  final TextEditingController _controlpassword=TextEditingController();
  final TextEditingController _controlconfirmpassword=TextEditingController();
  final _formkey = GlobalKey<FormState>();
  final String PasswordRegExp = r'^[0-9]{4}$';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.blue,
        title: Text("SignUp Screen",style: TextStyle(
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold,
          fontSize: 30,
          color: Colors.white,
        ),),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text("SignUP First",style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontStyle: FontStyle.italic,
                    ),),
                    SizedBox(height: 17,),
                    CircleAvatar(
                      radius: 50,
                      child: Icon(Icons.browse_gallery),
                      backgroundColor: Colors.grey,
                    ),
                    SizedBox(height: 6,),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Camera/Gallery open code here
                      },
                      icon: Icon(Icons.image),
                      label: Text("Select Image"),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 5,
                      ),
                    ),

                    SizedBox(height: 10,),
                    TextFormField(
                      controller: _controlname,
                      keyboardType: TextInputType.text,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.account_circle),
                          label: Text("Enter your Full Name",style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: Colors.black,
                          ),),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          )
                      ),
                      validator: (value){
                        if (value==null || value.isEmpty){
                          return"name is required";
                        }if(value.length<4){
                          return"your name should be at least 4 dijit";
                        }return null;
                      },
                    ),
                    SizedBox(height: 15,),
                    TextFormField(
                      controller: _controlcall,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.phone),
                          label: Text("Enter your Cell",style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: Colors.black,
                          ),),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          )
                      ),
                      validator: (value){
                        if (value==null || value.isEmpty){
                          return"mobile number required";
                        }if(value.length<11){
                          return"mobile number must be 1 dijit";
                        }return null;
                      },
                    ),
                    SizedBox(height: 15,),
                    TextFormField(
                      controller: _controlemail,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.email),
                          label: Text("Enter your Email",style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: Colors.black,
                          ),),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          )
                      ),
                      validator: (value){
                        if (value==null || value.isEmpty){
                          return"email is required";
                        }if (!EmailValidator.validate(value)){
                          return"enter a valid email adress";
                        }return null;
                      },
                    ),
                    SizedBox(height: 15,),
                    TextFormField(
                      controller: _controlpassword,
                      keyboardType: TextInputType.number,
                      obscureText: _obsecurepassword,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.password),
                          label: Text("Enter your Password",style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: Colors.black,
                          ),),
                          suffixIcon: IconButton(onPressed: (){
                            setState(() {
                              _obsecurepassword=!_obsecurepassword;
                            });
                          }, icon: Icon(
                            _obsecurepassword?Icons.visibility:Icons.visibility_off,
                          )),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          )
                      ),
                      validator: (value){
                        if (value == null || value.isEmpty){
                          return"enter a password";
                        }if (!RegExp(PasswordRegExp).hasMatch(value)){
                          return"password contain only four dijit";
                        }return null;
                      },
                    ),
                    SizedBox(height: 15,),
                    TextFormField(
                      controller: _controlconfirmpassword,
                      obscureText: _obsecureconfirmpassword,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                          prefixIcon: Icon(Icons.password),
                          label: Text("Enter Confirm Password",style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: Colors.black,
                          ),),
                          suffixIcon: IconButton(onPressed: (){
                            setState(() {
                              _obsecureconfirmpassword=!_obsecureconfirmpassword;
                            });
                          }, icon: Icon(
                            _obsecureconfirmpassword?Icons.visibility:Icons.visibility_off,
                          )),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          )
                      ),
                      validator: (value){
                        if (value==null||value.isEmpty){
                          return"enter confirm password";
                        }if (value!=_controlpassword.text){
                          return "confirm password should be same as above";
                        }return null;
                      },
                    ),
                    SizedBox(height: 15,),
                    ElevatedButton(onPressed: (){
                      if (_formkey.currentState!.validate()){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("SignUP successfully")));
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Loginfile()));
                      }
                    },style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue
                    ), child: Text("Login",style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                      color: Colors.white,
                    ),)),
                    SizedBox(height: 15,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("I have an account?",style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),),
                        SizedBox(width: 5,),
                        TextButton(onPressed: (){}, child: Text("Login",style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.blue,
                        ),)),
                      ],
                    ),
                    SizedBox(height: 25,),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
