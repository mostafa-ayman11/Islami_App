import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled9/Providers/Most_Recent_Providers.dart';
import 'package:untitled9/ui/Home/Taps/quran/quran_Resources.dart';
import 'package:untitled9/ui/Home/Taps/quran/sura_detils.dart';

import '../../utils/App_Assets.dart';
import '../../utils/App_Colors.dart';

class MostResnt extends StatefulWidget {
  MostResnt({super.key});

  @override
  State<MostResnt> createState() => _MostResntState();
}

class _MostResntState extends State<MostResnt> {
  late MostRecentProvider mostRecentProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      mostRecentProvider.getMOstRecentSuraList();
    });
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
    mostRecentProvider = Provider.of<MostRecentProvider>(context);
    return Visibility(
      visible: mostRecentProvider.mostRecentList.isNotEmpty,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Most Rasntly',
            style: Theme
                .of(context)
                .textTheme
                .headlineLarge,
          ),
          SizedBox(height: height * 0.01),
          SizedBox(
            width: double.infinity,
            height: height * 0.18,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsetsGeometry.zero,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      SuraDetils.routName,
                      arguments: mostRecentProvider.mostRecentList[index],
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.02,
                      vertical: height * 0.02,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColor.praimaryColor,
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              QuranResources
                                  .englishQuranSurahs[mostRecentProvider
                                  .mostRecentList[index]],
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColor.blackColor,
                              ),
                            ),
                            Text(
                              QuranResources.arabicQuranSuras[mostRecentProvider
                                  .mostRecentList[index]],
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppColor.blackColor,
                              ),
                            ),
                            Text(
                              '${QuranResources.ayaNumber[index]} Verses  ',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: AppColor.blackColor,
                              ),
                            ),
                          ],
                        ),
                        Image(image: AssetImage(AppAssets.continarQuran)),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: width * 0.02);
              },
              itemCount: mostRecentProvider.mostRecentList.length,
            ),
          ),
        ],
      ),
    );
  }
}
