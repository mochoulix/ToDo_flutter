import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:todo/auth/textfield.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formstate =GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Colors.black,
    body: Container(
      padding: EdgeInsets.only(top: 2),
      child: ListView(
        children: [
         Column(
            children: [
         Center(
          child: Container(
          child: Text("ToDo",style: TextStyle(color: Color(0xFF006D3D),fontWeight: FontWeight.bold,fontSize: 40),)),
         ),
         SizedBox(height: 5,),
         Container(
          height: 100,
          width: 100,
          child:  ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: Image.asset("images/logo2.png",fit: BoxFit.fill,)
          )),
          SizedBox(height: 40,),
         Form(
          key:formstate,
          child:  Container(
          padding: EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: Color(0xFF006D3D),),
          height: 500,
          child: Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Text("Sign In",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold)),),
            Center(child: Text("Welcome back sugn in to enjoy the best experience",style: TextStyle(color: Colors.white,fontSize: 13,fontWeight: FontWeight.w300),),),     
            
            SizedBox(height: 10,),       
            
            
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text("Username",style: TextStyle(color: Colors.white,fontSize:20,fontWeight: FontWeight.bold ),),
            ),
            SizedBox(height: 10,),   
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child:Textfield(

                 a: (val){
                  if(val!.isEmpty){
                    return "please enter the username";
                  }
                  return null;
                },
                controller: email,
                hint: 'Mo_chouli',
                hintColor: Colors.black,
                icon: Icons.person,
                inputType:TextInputType.text ,
              )
            ),
            
            SizedBox(height: 10,),       
            
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text("Password",style: TextStyle(color: Colors.white,fontSize:20,fontWeight: FontWeight.bold ),),
            ),
            SizedBox(height: 10,),   
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Textfield(
                a: (val) {
                 if (val!.isEmpty){
                  return "please enter the password";
                 }else {
                  if(val.length<8){
                    return "the password must contain at least 8 caractere";
                  }
                 }
                 return null;
                },
                controller: password,
                hint:"********" ,
                hintColor: Colors.black,
                icon: Icons.lock ,
                inputType: TextInputType.text,
                )
            ),
            SizedBox(height: 10,),
            Align(
              alignment: Alignment.topRight,
              child: TextButton(
                onPressed: (){

              }, 
              child: Text("Forget password?",style: TextStyle(color: Colors.white),)),
            ), 


            SizedBox(height: 15,),

            Center(
              child: Container(
                width: 60000,
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: MaterialButton(
                  onPressed: (){
              
                },
                color: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20)
                ),
                child: Text("Sign in",style: TextStyle(color: Colors.white),),
                ), 
                ),
            ),

            SizedBox(height: 10,),

            Center(
              child: Container(
                width: 60000,
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: MaterialButton(
                  onPressed: ()async{
                  if (formstate.currentState!.validate()) {
                   final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
                    email: email.text,
                    password: password.text,
                    );}

                },
                color: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20)
                ),
                child: Text("Sign in With Google",style: TextStyle(color: Colors.white),),
                ), 
                ),
            )                  
           ],
          )),
         ),)
         ],
      ),
    ])),
    );
  }
}