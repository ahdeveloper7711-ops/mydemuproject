import 'package:assignment/HomeFile.dart';
import 'package:assignment/SignUpfile.dart';
import 'package:assignment/bottemnavigation.dart';
import 'package:flutter/material.dart';
class Loginfile extends StatefulWidget {
  const Loginfile({super.key});

  @override
  State<Loginfile> createState() => _LoginfileState();
}

class _LoginfileState extends State<Loginfile> {
  bool _obsecurepassword=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,
        title: Text("LoginScreen",style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 30,
          color: Colors.white,
        ),),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                height: 500,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      spreadRadius: 3,
                      blurRadius: 7,
                      offset: Offset(0, 3),
                    ),
                  ],

                  color: Colors.grey,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("Login / SignIn",style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontStyle: FontStyle.italic,
                      ),),
                      SizedBox(height: 15,),
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.email),
                          label: Text("Enter your Email",style: TextStyle(
                            fontSize: 15,
                            color: Colors.black,
                          ),),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20),
                          )
                        ),
                      ),
                      SizedBox(height: 12,),
                      TextFormField(
                        obscureText: _obsecurepassword,
                        keyboardType: TextInputType.text,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.password),
                            label: Text("Enter your Password",style: TextStyle(
                              fontSize: 15,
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
                      ),
                      SizedBox(height: 8,),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(onPressed: (){}, child: Text("Forget password?",style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                          fontStyle: FontStyle.italic,
                        ),)),
                      ),
                      SizedBox(height: 8,),
                      ElevatedButton(onPressed: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Bottemnavigation()));
                      },style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue
                      ), child: Text("Login with google",style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Colors.white,
                      ),)),
                      SizedBox(height: 8,),
                      ElevatedButton(onPressed: (){},style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue
                      ), child: Text("Login with Apple",style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Colors.white,
                      ),)),
                      SizedBox(height: 12,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account",style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),),
                          SizedBox(width: 5,),
                          TextButton(onPressed: (){}, child: Text("SignUp",style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Colors.blue,
                          ),)),
                        ],
                      ),
                      SizedBox(height: 12,),
                      Text("Welcome Here",style: TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.yellow,
                        fontStyle: FontStyle.italic,
                        shadows: [
                          Shadow(
                            offset: Offset(2, 2),
                            blurRadius: 4,
                              color: Colors.orange.shade700
                          ),
                        ],
                      ),),



                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 40,),
            Align(
              alignment: Alignment.center,
              child:Text("Every great step begins with a single login.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  color: Colors.black,
                  fontSize: 25,
                  shadows: [
                    Shadow(
                        offset: Offset(2, 2),
                        blurRadius: 5,
                        color: Colors.grey.withOpacity(0.9)
                    )
                  ]
              ),),
            ),

          ],
        ),
      ),
    );
  }
}
