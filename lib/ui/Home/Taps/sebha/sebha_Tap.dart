import 'package:flutter/material.dart';
import 'package:untitled9/utils/App_Assets.dart';
import 'package:untitled9/utils/App_Colors.dart';
import 'package:untitled9/utils/App_Styles.dart';

class SebhaTap extends StatefulWidget {
  SebhaTap({super.key});

  int number = 0;
  String text = 'سبحان الله';
  int rotite = 1;

  @override
  State<SebhaTap> createState() => _SebhaTapState();
}

class _SebhaTapState extends State<SebhaTap> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(widget.text, style: AppStyles.bold36White),
        Image(image: AssetImage(AppAssets.sebhaTop)),
        InkWell(
          splashColor: AppColor.transparentColor,
          highlightColor: AppColor.transparentColor,
          onTap: () {
            widget.number++;
            if (widget.number == 33 && widget.text == 'سبحان الله') {
              widget.number = 0;
              widget.text = 'الحمدلله';
            }
            if (widget.number == 33 && widget.text == 'الحمدلله') {
              widget.number = 0;
              widget.text = 'الله اكبر';
            }
            if (widget.number == 33 && widget.text == 'الله اكبر') {
              widget.number = 0;
              widget.text = 'سبحان الله';
            }
            widget.rotite++;
            setState(() {});
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              RotatedBox(
                quarterTurns: widget.rotite,
                child: Image(image: AssetImage(AppAssets.sebhaBody)),
              ),
              Column(
                children: [
                  Text(widget.text, style: AppStyles.bold36White),
                  Text('${widget.number}', style: AppStyles.bold36White),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
