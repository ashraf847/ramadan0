
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:reactive_forms/reactive_forms.dart';

// ignore: must_be_immutable
class ReactivePasswordInputWidget extends ConsumerWidget {
  ReactivePasswordInputWidget({
    super.key,
    required this.hint,
    this.validationMessages,
    required this.controllerName,
    this.showEye,
    this.textInputAction,
  });
  final String hint;
  Map<String, String Function(Object)>? validationMessages;
  final String controllerName;
  final bool? showEye;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context, ref) {
    var showText = ref.watch(showTextProvider);
    return ReactiveTextField(
      cursorColor: Colors.white,
      textInputAction: textInputAction ?? TextInputAction.done,
      obscureText: !showText,  // سيتم إخفاء النص إذا showText كان false
      formControlName: controllerName,
      style: TextStyle(
        color: Theme.of(context).colorScheme.onPrimary
      ),
      decoration: InputDecoration(
        labelText: hint,
        labelStyle: TextStyle(
          color: Theme.of(context).colorScheme.secondary
        ),
        hintStyle: TextStyle(
          color: Theme.of(context).colorScheme.onPrimary
        ),
        errorStyle: TextStyle(
          color: Colors.red[400]
        ),
        border: UnderlineInputBorder(),
        suffixIcon: showEye == true
            ? IconButton(
                onPressed: () {
                  ref.read(showTextProvider.notifier).state = !showText;
                },
                icon: showText == true
                    ? Icon(Icons.remove_red_eye)
                    : Icon(Icons.visibility_off),
              )
            : null,
      ),
      validationMessages: validationMessages ?? 
          {
            "required": (o) => "مطلوب",
            "email": (o) => "غير صالحة",
            "minLength": (o) => "قصيرة",
          },
    );
  }
}

// تعيين القيمة الابتدائية للباسورد إلى غير مرئية (false)
final showTextProvider = StateProvider<bool>((ref) => false);
