import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:untitled9/Providers/Most_Recent_Providers.dart';
import 'package:untitled9/ui/Home/Taps/quran/quran_Resources.dart';
import 'package:untitled9/utils/App_Assets.dart';
import 'package:untitled9/utils/App_Colors.dart';
import 'package:untitled9/utils/App_Styles.dart';

class SuraDetils extends StatefulWidget {
  static const String routName = 'sura';

  const SuraDetils({super.key});

  @override
  State<SuraDetils> createState() => _SuraDetilsState();
}

class _SuraDetilsState extends State<SuraDetils> {
  late MostRecentProvider mostRecentProvider;
  String souraContent = '';

  // List<String> verses=[];
  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    mostRecentProvider.getMOstRecentSuraList();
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
    mostRecentProvider = Provider.of(context);
    int index = ModalRoute
        .of(context)
        ?.settings
        .arguments as int;
    if (souraContent.isEmpty) {
      lodSuraFile(index);
    }

    return Scaffold(
      // backgroundColor: AppColor.transparentColor,
      backgroundColor: AppColor.blackColor,
      appBar: AppBar(
        title: Text(
          QuranResources.englishQuranSurahs[index],
          style: AppStyles.bold24primary,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image(image: AssetImage(AppAssets.cornarLift)),
                Text(
                  QuranResources.arabicQuranSuras[index],
                  style: AppStyles.bold24primary,
                ),
                Image(image: AssetImage(AppAssets.cornerRhigit)),
              ],
            ),
            Expanded(
              child: souraContent.isEmpty
                  ? Center(
                child: CircularProgressIndicator(
                  color: AppColor.praimaryColor,
                ),
              )
                  : SingleChildScrollView(
                child: Text(
                  souraContent,
                  style: AppStyles.bold20praimary,
                  textDirection: TextDirection.rtl,
                ),
              ),
            ),
            Image(image: AssetImage(AppAssets.mosqoBottom)),
          ],
        ),
      ),
    );
  }

  void lodSuraFile(int index) async {
    String fileContent = await rootBundle.loadString(
      'assets/files/${index + 1}.txt',
    );
    List<String> lines = fileContent.split('\n');
    for (int i = 0; i < lines.length; i++) {
      lines[i] += '[${i + 1}] ';
    }
    souraContent = lines.join();

    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
