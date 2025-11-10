import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


// ignore: invalid_required_named_param
Widget defaultButton({
  double width = double.infinity,
  Color background = Colors.blue,
  bool isUpperCase = true,
  String text = '',
  @required var function,
}) =>
    Container(
      width: width,
      color: background,
      child: MaterialButton(onPressed: function,
        child:
        Text(
          isUpperCase ? text.toUpperCase() : text,
          style: const TextStyle(
            fontSize: 20.0,
            color: Colors.white,

          ),
        ),


      ),
    );

Widget defaultTextButton({
  @required var function,
  @required String? text, required TextStyle style,
}) => TextButton(onPressed: function, child: Text(text!.toUpperCase()),);

Widget defaultformfiled({

  @required TextEditingController? controller,
  @required TextInputType? type,
  var onChange,
  var onSubmit,
  @required var validate,
  var ontap,
  @required String? label,
  @required IconData? prefix,
  bool ispassword = false,
  IconData? suffix,
  var suffixpreesed,
  TextStyle? style,
  Color? colorBorder,


}) =>
    TextFormField(
      style: style,
      onTap: ontap,
      keyboardType: type,
      controller: controller,
      obscureText: ispassword,
      decoration: InputDecoration(
        border: const OutlineInputBorder(),
        labelText: label,
        prefixIcon: Icon(prefix,),
        suffixIcon: suffix != null ? IconButton(
            onPressed: suffixpreesed,
            icon: Icon(suffix)) : null,


      ),
      onFieldSubmitted: onSubmit,
      onChanged: onChange,
      validator: validate,


    );







void navigateTo(context, widget) =>
    Navigator.push(context,
      MaterialPageRoute(
        builder: (context) => widget,

      ),

    );

void navigateAndFinish(context, widget) =>
    Navigator.pushReplacement(context,
      MaterialPageRoute(
        builder: (context) => widget,
      ),

    );



