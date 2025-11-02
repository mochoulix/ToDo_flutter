import 'package:flutter/material.dart';

class Textfield extends StatelessWidget {
  
  final String? hint;
  final Color? hintColor;
  final IconData? icon;
  final TextInputType? inputType;
  final TextEditingController? controller;
  final FormFieldValidator<String>? a;
  const Textfield({super.key, required this.hint, required this.hintColor, required this.icon, required this.inputType, required this.controller, this.a});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
               validator: a,
                controller: controller ,
                keyboardType: inputType,
                decoration: InputDecoration(
                  hintText: "$hint",
                  hintStyle: TextStyle(color: hintColor ,fontWeight: FontWeight.w300),
                  prefixIcon: Icon(icon),
                  suffixIcon: IconButton(
                    onPressed: (){

                  }, 
                  icon: Icon(Icons.remove_red_eye)
                  ),
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.black,width: 2),
                    borderRadius: BorderRadius.circular(15)                  
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFF006D3D)),
                    borderRadius: BorderRadius.circular(10)                         
                  ),
                 
               ),
              );
  }
}