import 'package:flutter/material.dart';
import 'package:untitled9/ui/Home/Taps/hadeth/hadeth_Tap.dart';
import 'package:untitled9/ui/Home/Taps/quran/quran_Tap.dart';
import 'package:untitled9/ui/Home/Taps/radio/Radio.dart';
import 'package:untitled9/ui/Home/Taps/sebha/sebha_Tap.dart';
import 'package:untitled9/ui/Home/Taps/time/time_Tap.dart';
import 'package:untitled9/utils/App_Assets.dart';
import 'package:untitled9/utils/App_Colors.dart';

class HomeScreen extends StatefulWidget {
  static const String routNmae = 'homeScreen';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<String> BgImage = [
    AppAssets.quranBG,
    AppAssets.hadethBg,
    AppAssets.sebhaBg,
    AppAssets.radioBg,
    AppAssets.timeBg,
  ];

  List<Widget> taps = [
    QuranTap(),
    HadethTap(),
    SebhaTap(),
    RadioTap(),
    TimeTap(),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image(
          image: AssetImage(BgImage[selectedIndex]),
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          bottomNavigationBar: Theme(
            data: Theme.of(
              context,
            ).copyWith(canvasColor: AppColor.praimaryColor),
            child: BottomNavigationBar(
              currentIndex: selectedIndex,
              onTap: (index) {
                selectedIndex = index;
                setState(() {});
              },
              // type: BottomNavigationBarType.fixed,
              // backgroundColor: AppColor.praimaryColor,
              items: [
                BottomNavigationBarItem(
                  icon: buldNavBar(index: 0, assetName: AppAssets.iconQuran),
                  label: 'Quran',
                ),

                BottomNavigationBarItem(
                  icon: buldNavBar(index: 1, assetName: AppAssets.iconHadeth),
                  label: 'Hadeth',
                ),

                BottomNavigationBarItem(
                  icon: buldNavBar(index: 2, assetName: AppAssets.iconSebha),
                  label: 'Sebha',
                ),

                BottomNavigationBarItem(
                  icon: buldNavBar(index: 3, assetName: AppAssets.iconRadio),
                  label: 'Radio',
                ),

                BottomNavigationBarItem(
                  icon: buldNavBar(index: 4, assetName: AppAssets.iconTime),
                  label: 'Time',
                ),
              ],
            ),
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image(image: AssetImage(AppAssets.logo)),
              Expanded(child: taps[selectedIndex]),
            ],
          ),
        ),
      ],
    );
  }

  Widget buldNavBar({required int index, required String assetName}) {
    return selectedIndex == index
        ? Container(
      decoration: BoxDecoration(
        color: AppColor.selectedColor,
        borderRadius: BorderRadius.circular(66),
      ),
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      child: ImageIcon(AssetImage(assetName)),
    )
        : ImageIcon(AssetImage(assetName));
  }
}
