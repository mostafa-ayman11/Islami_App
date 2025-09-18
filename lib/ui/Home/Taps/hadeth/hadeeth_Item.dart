import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:untitled9/model/hadeth.dart';
import 'package:untitled9/utils/App_Assets.dart';
import 'package:untitled9/utils/App_Colors.dart';
import 'package:untitled9/utils/App_Styles.dart';

class HadeethItem extends StatefulWidget {
  int index;

  HadeethItem({super.key, required this.index});

  @override
  State<HadeethItem> createState() => _HadeethItemState();
}

class _HadeethItemState extends State<HadeethItem> {
  Hadeth? hadeth;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadHadethFile(widget.index);
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery
        .of(context)
        .size
        .width;
    var height = MediaQuery
        .of(context)
        .size
        .height;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(AppAssets.mosqoHadethBg)),
        borderRadius: BorderRadius.circular(20),
        color: AppColor.praimaryColor,
      ),
      child: hadeth == null
          ? Center(child: CircularProgressIndicator(color: AppColor.blackColor))
          : Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: height * 0.02,
              left: width * 0.02,
              right: width * 0.02,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image(image: AssetImage(AppAssets.cornarLiftHadet)),
                Expanded(
                  child: Text(
                    hadeth?.title ?? '',
                    style: AppStyles.bold24black,
                    textAlign: TextAlign.center,
                  ),
                ),
                Image(image: AssetImage(AppAssets.cornerRhigtHadeth)),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                hadeth?.content ?? '',
                textAlign: TextAlign.center,
                style: AppStyles.bold16black,
              ),
            ),
          ),
          Image(image: AssetImage(AppAssets.mosqoHadeth)),
        ],
      ),
    );
  }

  void loadHadethFile(int index) async {
    String fileContent = await rootBundle.loadString(
      'assets/files/Hadeeth/h$index.txt',
    );
    String title = fileContent.substring(0, fileContent.indexOf('\n'));
    String content = fileContent.substring(fileContent.indexOf('\n'));
    hadeth = Hadeth(content: content, title: title);
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
