import "package:flutter/material.dart";
import "package:flutter/cupertino.dart";
import "package:rush_kebab/core/localization/app_localizations.dart";

part "app_colors.dart";

void goTo(BuildContext context, Widget page, {bool clearAllPreviousRoutes = false}){
  if(clearAllPreviousRoutes){
    Navigator.pushAndRemoveUntil(context, CupertinoPageRoute(builder: (context) => page), (route) => false);
  }else{
    Navigator.push(context, CupertinoPageRoute(builder: (context) => page));
  }
}

void goBack(BuildContext context){
  Navigator.pop(context);
}

Widget loading({double radius = 10}){
  return CupertinoActivityIndicator(radius: radius);
}

class LoadingWidget extends StatelessWidget{
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context){
    return Container(
      height: 70,
      width: 70,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(16)
      ),
      child: Center(
        child: loading(radius: 15)
      )
    );
  }
}

String trans(BuildContext context, {required String key}){
  return AppLocalizations.of(context)!.translate(key);
}

class NextButton extends StatelessWidget{
  final bool active;

  final void Function()? errorCallback;

  final void Function() onPressed;

  const NextButton({this.active = true, required this.onPressed, this.errorCallback, super.key});

  @override
  Widget build(BuildContext context){
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.6),
            offset: const Offset(0, 4),
            blurRadius: 10,
            spreadRadius: 0
          )
        ],
        borderRadius: BorderRadius.circular(12)
      ),
      child: ElevatedButton(

        onPressed: (){
          if(active){
            onPressed();
          }else{
            errorCallback?.call();
          }
        },
        style: ElevatedButton.styleFrom(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)
          ),
          backgroundColor: active ? Colors.red : AppColors.darkRed,
        ),
        child: Text(
            trans(context, key: "next"),
            style: TextStyle(
                color: Colors.white,
                fontFamily: "Vag",
                fontSize: 25
            )
        ),

      )
    );
  }
}

class PhoneValidator{
  static bool validate(String phoneNumber){
    if(int.tryParse(phoneNumber)==null) return false;

    if(![6, 7].contains(int.parse(phoneNumber[0]))) return false;

    if(phoneNumber.length < 8 && phoneNumber.length > 9) return false;

    return true;
  }
}