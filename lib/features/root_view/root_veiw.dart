import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/styling/app_colors.dart';
import '../home_page/home_page_screen.dart';
import '../statistics/statistics_screen.dart';

class RootView extends StatefulWidget {
  const RootView({super.key});

  @override
  State<RootView> createState() => _RootViewState();
}

class _RootViewState extends State<RootView> {
  int currentIndex = 0;

  List<Widget> screens = [
    const HomePageScreen(),
    const StatisticsScreen(),
    //    const CustomLineChart(isShowingMainData: true),
    Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.yellow,
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.yellow,
    ),
    Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.yellow,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: screens[currentIndex],
        bottomNavigationBar: CustomBottomNagivationBar(
          //  onDestinationSelected: (index) {
          // setState(() {
          //   currentView = index;
          // });
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
            // controller.animateToPage(
            //   duration: const Duration(milliseconds: 300),
            //   curve: Curves.easeInOut,
            // );
          },
        ),
      ),
    );
  }
}

class CustomBottomNagivationBar extends StatelessWidget {
  const CustomBottomNagivationBar({
    super.key,
    this.currentIndex = 0,
    this.onTap,
  });
  final int currentIndex;
  final void Function(int)? onTap;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      unselectedItemColor: Colors.grey,
      elevation: 1,
      selectedItemColor: AppColors.primaryColor,
      currentIndex: currentIndex,
      onTap: onTap,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.home, size: 30.sp),
          label: "Home",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.manage_history, size: 30.sp),
          label: "Statistics",
        ),
        BottomNavigationBarItem(
          icon: Container(
            width: 48.sp,
            height: 48.sp,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(Icons.add, color: Colors.white, size: 30.sp),
          ),
          label: "Search",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.card_membership_outlined, size: 30.sp),
          label: "My Card",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person, size: 30.sp),
          label: "Profile",
        ),
      ],
    );
  }
}
