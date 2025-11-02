import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:todo/auth/textfield.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _RegistreState();
}

class _RegistreState extends State<Signup> {
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController email = TextEditingController();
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
          SizedBox(height: 10,),
         Form(
          key:formstate,
          child:  Container(
          padding: EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          color: Color(0xFF006D3D),),
          height: 700,
          child: Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Text("Register",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold)),),
            Center(child: Text("Create new account for better services",style: TextStyle(color: Colors.white,fontSize: 15,fontWeight: FontWeight.w300),),),     
            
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
                controller: username,
                hint: 'Mo_chouli',
                hintColor: Colors.black,
                icon: Icons.person,
                inputType:TextInputType.text ,
              )
            ),
            
            SizedBox(height: 10,),       
            
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text("Email",style: TextStyle(color: Colors.white,fontSize:20,fontWeight: FontWeight.bold ),),
            ),
            SizedBox(height: 10,),   
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Textfield(
                a:(val) {
                  bool b = val!.contains("@gmail.com"); 
                  if(!b){
                    return "please enter a correct email";
                  }
                  return null;
                },
                controller: email,
                hint:"exampl@gmail.com" ,
                hintColor: Colors.black,
                icon: Icons.email ,
                inputType: TextInputType.emailAddress,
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
                hint: '********',
                hintColor: Colors.black,
                icon: Icons.lock,
                inputType:TextInputType.text ,
              )
            ),

            SizedBox(height: 15,),

            Center(
              child: Container(
                width: 60000,
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: MaterialButton(
                onPressed: () async {
                if(formstate.currentState!.validate()){
                try {
                final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
                email: email.text,
                password: password.text,
                );
                Navigator.of(context).pushReplacementNamed("home");
                }on FirebaseAuthException catch (e) {
                print("Error code: ${e.code}");
                AwesomeDialog(
                context: context,
                dialogType: DialogType.error,
                animType: AnimType.bottomSlide,
                title: 'Error',
                desc: 'Wrong email or  weak password.',
                ).show();
                } 
                }else{
                  print("=========== non valide");
                  
                }
                },
                color: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20)
                ),
                child: Text("Sign Up",style: TextStyle(color: Colors.white),),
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
                  onPressed: (){
              
                },
                color: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(20)
                ),
                child: Text("Sign Up With Google",style: TextStyle(color: Colors.white),),
                ), 
                ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 57),
              child: Row(
              children: [
              Text("Already have an account?",style: TextStyle(color: Colors.white,fontSize: 15,fontWeight: FontWeight.w400),),

              TextButton(
              onPressed: (){
                Navigator.of(context).pushNamed("signin");
              },
              child: Text("Sign in",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),), 
            ) ]))                         
           ],
          )),
         ),)
         ],
      ),
    ])),
    );
  }
}