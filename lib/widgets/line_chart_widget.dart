// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';

// class LineChartWidget extends StatelessWidget {
//   const LineChartWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         color: Colors.white.withValues(alpha: 0.05),
//         borderRadius: BorderRadius.circular(24),
//         border: Border.all(
//           color: Colors.white.withValues(alpha: 0.1),
//           width: 1,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Revenue Overview',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   SizedBox(height: 4),
//                   Text(
//                     'Monthly growth analysis',
//                     style: TextStyle(
//                       color: Colors.white38,
//                       fontSize: 13,
//                     ),
//                   ),
//                 ],
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withValues(alpha: 0.05),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Row(
//                   children: [
//                     Text(
//                       'Last 6 Months',
//                       style: TextStyle(color: Colors.white70, fontSize: 12),
//                     ),
//                     SizedBox(width: 8),
//                     Icon(Icons.keyboard_arrow_down, color: Colors.white70, size: 16),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 40),
//           SizedBox(
//             height: 250,
//             child: LineChart(
//               LineChartData(
//                 gridData: const FlGridData(show: false),
//                 titlesData: FlTitlesData(
//                   bottomTitles: AxisTitles(
//                     sideTitles: SideTitles(
//                       showTitles: true,
//                       reservedSize: 32,
//                       interval: 1,
//                       getTitlesWidget: (value, meta) {
//                         const style = TextStyle(
//                           color: Colors.white38,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 12,
//                         );
//                         String text = '';
//                         switch (value.toInt()) {
//                           case 0: text = 'JAN'; break;
//                           case 2: text = 'MAR'; break;
//                           case 4: text = 'MAY'; break;
//                           case 6: text = 'JUL'; break;
//                           case 8: text = 'SEP'; break;
//                           case 10: text = 'NOV'; break;
//                         }
//                         return SideTitleWidget(
//                           meta: meta,
//                           space: 10,
//                           child: Text(text, style: style),
//                         );
//                       },
//                     ),
//                   ),
//                   leftTitles: AxisTitles(
//                     sideTitles: SideTitles(
//                       showTitles: true,
//                       reservedSize: 42,
//                       interval: 4,
//                       getTitlesWidget: (value, meta) {
//                         return SideTitleWidget(
//                           meta: meta,
//                           space: 10,
//                           child: Text(
//                             '$value\k',
//                             style: const TextStyle(
//                               color: Colors.white38,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 12,
//                             ),
//                           ),
//                         );
//                       },
//                     ),
//                   ),
//                   topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
//                   rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
//                 ),
//                 borderData: FlBorderData(show: false),
//                 lineBarsData: [
//                   LineChartBarData(
//                     spots: const [
//                       FlSpot(0, 3),
//                       FlSpot(2, 2.5),
//                       FlSpot(4, 5.2),
//                       FlSpot(6, 4.8),
//                       FlSpot(8, 7.5),
//                       FlSpot(10, 6.2),
//                     ],
//                     isCurved: true,
//                     gradient: const LinearGradient(
//                       colors: [Colors.deepPurpleAccent, Colors.blueAccent],
//                     ),
//                     barWidth: 4,
//                     isStrokeCapRound: true,
//                     dotData: const FlDotData(show: false),
//                     belowBarData: BarAreaData(
//                       show: true,
//                       gradient: LinearGradient(
//                         colors: [
//                           Colors.deepPurpleAccent.withValues(alpha: 0.1),
//                           Colors.blueAccent.withValues(alpha: 0.0),
//                         ],
//                         begin: Alignment.topCenter,
//                         end: Alignment.bottomCenter,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
