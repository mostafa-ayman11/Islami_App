import 'package:flutter/material.dart';
import 'package:untitled9/ui/witget/continar_Radio.dart';
import 'package:untitled9/utils/App_Assets.dart';
import 'package:untitled9/utils/App_Colors.dart';
import 'package:untitled9/utils/App_Styles.dart';

class RadioTap extends StatelessWidget {
  static const String routeName = "RadioScreen";

  const RadioTap({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            ContinarRadio(
              colorContinar: AppColor.praimaryColor,
              text: 'Radio',
              textStyle: AppStyles.bold16black,
            ),
            ContinarRadio(
              colorContinar: Color(0xff202020),
              text: 'Reciters',
              textStyle: AppStyles.bold16white,
            ),
          ],
        ),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.only(top: 10),
            itemBuilder: (context, index) {
              return Image(image: AssetImage(AppAssets.continarRadioMosqo));
            },
            itemCount: 6,
            separatorBuilder: (context, index) {
              return SizedBox(height: 8);
            },
          ),
        ),
      ],
    );
  }
}
