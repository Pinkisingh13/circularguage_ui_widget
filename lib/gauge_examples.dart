import 'package:flutter/material.dart';
import 'shareable_gauge_widget.dart';
import 'detailed_gauge_widget.dart';

class GaugeExamplesScreen extends StatelessWidget {
  const GaugeExamplesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1E),
      // appBar: AppBar(
      //   title: const Text('Flutter Gauge Widgets'),
      //   backgroundColor: const Color(0xFF1D8DFD),
      // ),
      appBar: AppBar(backgroundColor: const Color(0xFF0F0F1E),),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 0, bottom: 16, right: 16, left: 16),
        child: Column(
          children: [
            const Text(
              'Detailed Circular Gauge',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'With Data Labels and Markers',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 24),

            const DetailedCircularGauge(
              currentValue: 1329.50,
              highLimit: 1450.0,
              targetValue: 1325.0,
              lowLimit: 1280.0,
              minValue: 1200.0,
              maxValue: 1600.0,
              unit: '₹',
              minRange: 1200.0,
              maxRange: 1600.0,
            ),

            const SizedBox(height: 40),
            const Divider(),
            const SizedBox(height: 24),

            const Text(
              'Simple Circular Gauge',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            const SimpleCircularGauge(
              value: 75.5,
              minValue: 0,
              maxValue: 100,
              label: 'Progress',
              unit: '%',
              gaugeColor: Color(0xFF10B981),
            ),

            const SizedBox(height: 40),

            const Text(
              'Gradient Gauge',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            const GradientGauge(
              percentage: 12.5,
              title: 'PROFIT',
              subtitle: '+₹2580',
              gradientColors: [
                Color(0xFFEF4444),
                Color(0xFFEAB308),
                Color(0xFF10B981),
              ],
            ),

            const SizedBox(height: 40),

            const Text(
              'Mini Gauges',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                CompactGauge(
                  value: 45,
                  maxValue: 100,
                  label: 'CPU',
                  color: Color(0xFF3B82F6),
                ),
                CompactGauge(
                  value: 78,
                  maxValue: 100,
                  label: 'Memory',
                  color: Color(0xFFF59E0B),
                ),
                CompactGauge(
                  value: 92,
                  maxValue: 100,
                  label: 'Disk',
                  color: Color(0xFFEF4444),
                ),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
