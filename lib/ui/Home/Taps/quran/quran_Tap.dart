import 'package:flutter/material.dart';
import 'package:untitled9/ui/Home/Taps/quran/quran_Resources.dart';
import 'package:untitled9/ui/Home/Taps/quran/sura_detils.dart';
import 'package:untitled9/ui/witget/Most_Resnt.dart';
import 'package:untitled9/utils/App_Assets.dart';
import 'package:untitled9/utils/App_Colors.dart';
import 'package:untitled9/utils/App_Styles.dart';
import 'package:untitled9/utils/shared_preferences.dart';

class QuranTap extends StatefulWidget {
  QuranTap({super.key});

  @override
  State<QuranTap> createState() => _QuranTapState();
}

class _QuranTapState extends State<QuranTap> {
  List<int> filtarList = List.generate(114, (index) => index);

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

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: width * 0.04),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            style: AppStyles.bold16white,
            onChanged: (newText) {
              searchByNewText(newText);
            },
            decoration: InputDecoration(
              hintText: 'Sura Name',
              hintStyle: Theme
                  .of(context)
                  .textTheme
                  .headlineLarge,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColor.praimaryColor, width: 2),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppColor.praimaryColor, width: 2),
              ),
              prefixIcon: ImageIcon(
                AssetImage(AppAssets.quranLogo),
                color: AppColor.praimaryColor,
              ),
            ),
            cursorColor: AppColor.praimaryColor,
          ),
          SizedBox(height: height * 0.02),
          MostResnt(),
          SizedBox(height: height * 0.01),
          Text('Sura List', style: Theme
              .of(context)
              .textTheme
              .headlineLarge),
          SizedBox(height: height * 0.01),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    saveNewSuraList(filtarList[index]);

                    Navigator.of(context).pushNamed(
                      SuraDetils.routName,
                      arguments: filtarList[index],
                    );
                  },
                  child: Row(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          ImageIcon(
                            AssetImage(AppAssets.sura),
                            color: AppColor.whiteColor,
                            size: height * 0.05,
                          ),
                          Text(
                            '${filtarList[index] + 1}',
                            style: Theme
                                .of(context)
                                .textTheme
                                .headlineLarge,
                          ),
                        ],
                      ),
                      SizedBox(width: width * 0.06),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            QuranResources
                                .englishQuranSurahs[filtarList[index]],
                            style: Theme
                                .of(context)
                                .textTheme
                                .headlineLarge,
                          ),
                          Text(
                            '${QuranResources
                                .ayaNumber[filtarList[index]]} Verses  ',
                            style: TextStyle(
                              color: AppColor.whiteColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      Text(
                        QuranResources.arabicQuranSuras[filtarList[index]],
                        style: Theme
                            .of(context)
                            .textTheme
                            .headlineLarge,
                      ),
                      SizedBox(height: height * 0.09),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                  child: Divider(height: 2, color: AppColor.whiteColor),
                );
              },
              itemCount: filtarList.length,
            ),
          ),
        ],
      ),
    );
  }

  void searchByNewText(String newText) {
    List<int> filterSearchList = [];
    for (int i = 0; i < QuranResources.englishQuranSurahs.length; i++) {
      if (QuranResources.englishQuranSurahs[i].toLowerCase().contains(
        newText.toLowerCase(),
      )) {
        filterSearchList.add(i);
      }
      if (QuranResources.arabicQuranSuras[i].contains(newText)) {
        filterSearchList.add(i);
      }
    }
    filtarList = filterSearchList;
    setState(() {});
  }
}
