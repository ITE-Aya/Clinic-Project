
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../consts/color_const.dart';

class AppNavBar extends StatelessWidget {
  const AppNavBar({super.key, required this.inx});

  final int inx;
  static const List<Map<String, dynamic>> pages = [
    {'route': '/', 'text': 'Home', 'icon': Icon(Icons.home)},
    {'route': '/', 'text': 'Favorite', 'icon': Icon(Icons.favorite)},
    {'route': '/', 'text': 'Contact', 'icon': Icon(Icons.call)},
    {'route': '/', 'text': 'Properities', 'icon': Icon(CupertinoIcons.house_fill)},
  ];

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context);
    return Stack(
      children: [
        Hero(
          tag: '55sd',
          child: SizedBox(
            height: 27.5.vmin,
            child: Column(
              children: [
                Spacer(flex: 2,),
                Expanded(
                  flex: 5,
                  child: Container(
                    color: AppColors.offWhite,
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          height: 27.5.vmin,
          width: double.infinity,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(10.vmin))),
          padding: EdgeInsets.symmetric(vertical: 2.5.vmin),
          child: IconTheme(
            data: IconThemeData(
                size: 7.5.vmin
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (int i = 0; i < pages.length; i++)
                  if (i == inx)
                    Column(
                      children: [
                        Hero(
                          tag: 'nav',
                          child: Container(
                            padding: EdgeInsets.all(3.vmin),
                            decoration: BoxDecoration(
                                color: AppColors.lightGrey,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.white,
                                  width: 1.vmin
                                )
                            ),
                            child: IconTheme(
                                data: IconThemeData(
                                  color: AppColors.blue,
                                  size: 7.5.vmin
                                ),
                                child:pages[i]['icon']
                            )
                          ),
                        ),
                        SizedBox(
                          height: 1.vmin,
                        ),
                        Text(
                          pages[i]['text'].toString().tr,
                          style: TextStyle(
                              color: AppColors.blue,
                              fontWeight: FontWeight.bold
                          ),
                        )
                      ],
                    )
                  else
                    IconButton(
                      onPressed: () => Get.offAllNamed(pages[i]['route']),
                      icon: Hero(
                          tag: '$i-icon',
                          child:pages[i]['icon']
                      ),
                      color: AppColors.grey,
                    ),
                IconButton(
                  onPressed: () => Scaffold.of(context).openDrawer(),
                  icon: Icon(Icons.more_horiz),
                  color: AppColors.grey,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
