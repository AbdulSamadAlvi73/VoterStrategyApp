import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:votestrategy/constant/data_const.dart';
import 'package:votestrategy/constant/design_const.dart';

class CanvassChart extends StatefulWidget {
  const CanvassChart({super.key});

  @override
  State<CanvassChart> createState() => _CanvassChartState();
}

class _CanvassChartState extends State<CanvassChart> {
  List<BarChartGroupData> _getCanvassGroups({required double voters, required double totalperson, required double decline}) {
    final votersColor = const Color(0xFF92278F);
    final declineColor = const Color(0xFFE53935);
    final totalColor = const Color(0xffE09F37);
    List<BarChartGroupData> chartList = [];

    for (var i = 0; i < 3; i++) {
      chartList.add(
        BarChartGroupData(
          x: 0,
          barRods: [
            BarChartRodData(
              toY: voters,
              color: votersColor,
              width: 20,
              borderRadius: BorderRadius.circular(2),
            ),
            BarChartRodData(
              toY: totalperson,
              color: totalColor,
              width: 20,
              borderRadius: BorderRadius.circular(2),
            ),
            BarChartRodData(
              toY: decline,
              color: declineColor,
              width: 20,
              borderRadius: BorderRadius.circular(2),
            ),
          ],
        ),
      );
    }

    return chartList;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(DataConst.kHighBorderRadius),
         border: Border.all(
          color: DesignConst.kGreyBorderColor,
          width: 1
        )
      ),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text('Canvassing Coverage', style: Theme.of(context).textTheme.displayLarge,),
        subtitle: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                maxY: 100,
                barGroups: _getCanvassGroups(
                  voters: 70,
                  totalperson: 90,
                  decline: 20
                ),
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 20,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          '${value.toInt()}%',
                          style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            fontWeight: FontWeight.w400,
                          ),
                        );
                      },
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                ),
          
                gridData: FlGridData(
                  show: true,
                  drawHorizontalLine: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (val) {
                    return FlLine(
                      strokeWidth: 1,
                      color: DesignConst.kGreyBorderColor,
                    );
                  },
                ),
                borderData: FlBorderData(
                  show: true,
                  border: Border.symmetric(
                    horizontal: BorderSide(color: DesignConst.kGreyBorderColor),
                  ),
                ),
                groupsSpace: 30,
                barTouchData: BarTouchData(enabled: false),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
