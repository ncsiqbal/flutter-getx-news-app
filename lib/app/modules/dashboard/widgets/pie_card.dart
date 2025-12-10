import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PieCard extends StatelessWidget {
  const PieCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Corrective (Machine)",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),

          SizedBox(height: 20),

          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                centerSpaceRadius: 40,
                sections: [
                  PieChartSectionData(
                    value: 43,
                    color: Color(0xFFFFC0C0),
                    title: "43%",
                    radius: 55,
                  ),
                  PieChartSectionData(
                    value: 20,
                    color: Color(0xFFFCDC9C),
                    title: "20%",
                    radius: 50,
                  ),
                  PieChartSectionData(
                    value: 15,
                    color: Color(0xFFBFC8E6),
                    title: "15%",
                    radius: 50,
                  ),
                  PieChartSectionData(
                    value: 10,
                    color: Color(0xFF8AD7C1),
                    title: "10%",
                    radius: 48,
                  ),
                  PieChartSectionData(
                    value: 10,
                    color: Color(0xFF7FB8FF),
                    title: "10%",
                    radius: 48,
                  ),
                  PieChartSectionData(
                    value: 5,
                    color: Color(0xFFAADCF4),
                    title: "5%",
                    radius: 40,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}
