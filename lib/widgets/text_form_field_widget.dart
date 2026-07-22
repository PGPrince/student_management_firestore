import 'package:flutter/material.dart';

class TextFormFieldWidget extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool obsecureText;
  final String? Function(String?)? validator;
  final AutovalidateMode autovalidateMode;

  const TextFormFieldWidget({
    super.key,
    required this.hintText,
    this.controller,
    this.obsecureText = false,
    this.validator,
    this.autovalidateMode = AutovalidateMode.disabled,
  });

  @override
  State<TextFormFieldWidget> createState() => _TextFormFieldWidgetState();
}

class _TextFormFieldWidgetState extends State<TextFormFieldWidget> {
  late bool isObscure;

  @override
  void initState() {
    super.initState();
    isObscure = widget.obsecureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: widget.autovalidateMode,
      controller: widget.controller,
      obscureText: isObscure,
      validator: widget.validator,
      decoration: InputDecoration(
        hintText: widget.hintText,

        suffixIcon: widget.obsecureText
            ? IconButton(
                icon: Icon(isObscure ? Icons.visibility : Icons.visibility_off),
                onPressed: () {
                  setState(() {
                    isObscure = !isObscure;
                  });
                },
              )
            : null,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue),
        ),
      ),
    );
  }
}
