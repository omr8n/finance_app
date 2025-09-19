// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// import '../../core/styling/app_colors.dart';
// import '../../core/widgets/spacing_widgets.dart';

// class StatisticsScreen extends StatefulWidget {
//   const StatisticsScreen({super.key});

//   @override
//   State<StatisticsScreen> createState() => _StatisticsScreenState();
// }

// class _StatisticsScreenState extends State<StatisticsScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 24.w),
//       child: Column(
//         children: [
//           HeightSpace(50),
//           SizedBox(
//             height: 236.h,
//             width: double.infinity,
//             child: BarChart(
//               BarChartData(
//                 //   barTouchData: barTouchData,
//                 titlesData: titlesData,
//                 borderData: borderData,
//                 barGroups: barGroups,
//                 gridData: const FlGridData(show: true),
//                 alignment: BarChartAlignment.spaceAround,
//                 maxY: 8,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget getTitles(double value, TitleMeta meta) {
//     final style = TextStyle(
//       color: Colors.grey,
//       fontWeight: FontWeight.bold,
//       fontSize: 14,
//     );
//     String text;
//     switch (value.toInt()) {
//       case 0:
//         text = 'Jan';
//         break;
//       case 1:
//         text = 'Feb';
//         break;
//       case 2:
//         text = 'Mar';
//         break;
//       case 3:
//         text = 'Apr';
//         break;
//       case 4:
//         text = 'Jaun';
//         break;
//       case 5:
//         text = 'July';
//         break;
//       case 6:
//         text = 'Sn';
//         break;
//       default:
//         text = '';
//         break;
//     }
//     return SideTitleWidget(
//       space: 4,
//       meta: meta,
//       child: Text(text, style: style),
//     );
//   }

//   FlTitlesData get titlesData => FlTitlesData(
//     show: true,
//     bottomTitles: AxisTitles(
//       sideTitles: SideTitles(
//         showTitles: true,
//         reservedSize: 20,
//         interval: 2,
//         getTitlesWidget: getTitles,
//       ),
//     ),
//     leftTitles: AxisTitles(
//       sideTitles: SideTitles(
//         showTitles: true,
//         interval: 1,
//         reservedSize: 28,
//         getTitlesWidget: (value, meta) => Text(
//           "${value.toInt()}k",
//           style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
//         ),
//       ),
//     ),
//     topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
//     rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
//   );

//   FlBorderData get borderData => FlBorderData(show: false);

//   List<BarChartGroupData> get barGroups => [
//     for (int i = 0; i < 5; i++)
//       BarChartGroupData(
//         x: i,
//         barRods: [
//           BarChartRodData(
//             toY: 5,
//             color: AppColors.primaryColor,
//             width: 12.w,
//             borderRadius: BorderRadius.only(
//               topRight: Radius.circular(8.r),
//               topLeft: Radius.circular(8.r),
//             ),
//           ),
//           BarChartRodData(
//             toY: 3,
//             color: Color(0xff303A6E),
//             width: 12.w,
//             borderRadius: BorderRadius.only(
//               topRight: Radius.circular(8.r),
//               topLeft: Radius.circular(8.r),
//             ),
//           ),
//         ],
//       ),
//   ];
// }
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/styling/app_colors.dart';
import '../../core/widgets/spacing_widgets.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  final months = ['Jan', 'Feb', 'Mar', 'Apr', 'Jun', 'Jul', 'Sep'];

  final barData = [
    [15.0, 7.0],
    [6.0, 4.0],
    [7.0, 2.0],
    [3.0, 5.0],
    [4.0, 4.0],
    [6.0, 3.0],
    [2.0, 5.0],
  ];

  @override
  Widget build(BuildContext context) {
    final maxY = barData.expand((e) => e).reduce((a, b) => a > b ? a : b) + 2;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        children: [
          HeightSpace(50),
          SizedBox(
            height: 236.h,
            width: double.infinity,
            child: BarChart(
              BarChartData(
                titlesData: titlesData,
                borderData: borderData,
                barGroups: barGroups,
                gridData: const FlGridData(show: true),
                alignment: BarChartAlignment.spaceAround,
                maxY: maxY,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget getTitles(double value, TitleMeta meta) {
    final style = TextStyle(
      color: Colors.grey,
      fontWeight: FontWeight.bold,
      fontSize: 14.sp,
    );

    String text = (value.toInt() >= 0 && value.toInt() < months.length)
        ? months[value.toInt()]
        : '';

    return SideTitleWidget(
      space: 4,
      meta: meta,
      child: Text(text, style: style),
    );
  }

  FlTitlesData get titlesData => FlTitlesData(
    show: true,
    bottomTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        reservedSize: 20,
        interval: 1,
        getTitlesWidget: getTitles,
      ),
    ),
    leftTitles: AxisTitles(
      sideTitles: SideTitles(
        showTitles: true,
        interval: 1,
        reservedSize: 28,
        getTitlesWidget: (value, meta) => Text(
          "${value.toInt()}k",
          style: TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.bold,
            fontSize: 12.sp,
          ),
        ),
      ),
    ),
    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
  );

  FlBorderData get borderData => FlBorderData(show: false);

  List<BarChartGroupData> get barGroups => [
    for (int i = 0; i < barData.length; i++)
      BarChartGroupData(
        x: i,
        barRods: [
          for (int j = 0; j < barData[i].length; j++)
            BarChartRodData(
              toY: barData[i][j],
              color: j == 0 ? AppColors.primaryColor : const Color(0xff303A6E),
              width: 12.w,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(8.r),
                topLeft: Radius.circular(8.r),
              ),
            ),
        ],
      ),
  ];
}
