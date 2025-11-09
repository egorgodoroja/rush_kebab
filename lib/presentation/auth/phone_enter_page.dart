import "package:flutter/material.dart";
import "package:rush_kebab/core/bloc/auth_bloc/auth_bloc.dart";
import "package:rush_kebab/core/utils/utils.dart";

class PhoneEnterPage extends StatefulWidget{
  const PhoneEnterPage({super.key});

  @override
  State<PhoneEnterPage> createState() => _PhoneEnterPageState();
}

class _PhoneEnterPageState extends State<PhoneEnterPage>{

  TextEditingController controller = TextEditingController();

  String errorText = "";

  String phoneNumber = "";

  bool _valid = false;

  @override
  Widget build(BuildContext context){
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColors.red,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            trans(context, key: "registration"),
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Geologica",
              fontSize: 30
            ),
          ),
          SizedBox(height: size.height*0.2),
          Text(
            trans(context, key: "enter_your_phone_number"),
            style: TextStyle(
              color: Colors.white,
              fontFamily: "Geologica"
            )
          ),
          const SizedBox(height: 5),
          _buildPhoneNumberEnterWidget(),
          const SizedBox(height: 5),
          Text(errorText, style: TextStyle(color: Colors.white, fontFamily: "Geologica")),
          SizedBox(height: size.height*0.1),
          Center(
            child: NextButton(
              active: _valid,
              onPressed: (){},
              errorCallback: () => setState((){errorText = trans(context, key: "phone_number_invalid");}),
            )
          )
        ]
      )
    );
  }

  Widget _buildPhoneNumberEnterWidget(){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 5.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.darkRed,
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 15,
                  backgroundImage: AssetImage("assets/images/ro_flag.png"),
                ),
                const SizedBox(width: 5),
                Text(
                  "373",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: "Geologica",
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: AppColors.darkRed,
              ),
              padding: EdgeInsets.all(3.0),
              child: TextField(
                onChanged: (value) {
                  phoneNumber = value;
                  _valid = PhoneValidator.validate(phoneNumber);
                  setState(() {});
                },
                style: TextStyle(color: Colors.white),
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "00 000 000",
                  hintStyle: TextStyle(color: Colors.white54),
                ),
              ),
            ),
          ),
        ],
      ),
    );

  }
}