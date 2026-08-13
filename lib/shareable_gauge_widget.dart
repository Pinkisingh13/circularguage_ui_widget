import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class SimpleCircularGauge extends StatelessWidget {
  final double value;
  final double minValue;
  final double maxValue;
  final String label;
  final String unit;
  final Color gaugeColor;
  final Color textColor;
  final Color backgroundColor;

  const SimpleCircularGauge({
    super.key,
    required this.value,
    this.minValue = 0,
    this.maxValue = 100,
    this.label = '',
    this.unit = '',
    this.gaugeColor = const Color(0xFF10B981),
    this.textColor = const Color(0xFFE1E0FE),
    this.backgroundColor = const Color(0xFF27283E),
  });

  @override
  Widget build(BuildContext context) {
    final normalizedValue = ((value - minValue) / (maxValue - minValue) * 100)
        .clamp(0.0, 100.0);

    return Container(
      width: 270,
      height: 270,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: SfRadialGauge(
        enableLoadingAnimation: true,
        animationDuration: 1000,
        axes: <RadialAxis>[
          RadialAxis(
            minimum: 0,
            maximum: 100,
            startAngle: 135,
            endAngle: 45,
            radiusFactor: 0.85,
            showLabels: false,
            showTicks: true,
            ticksPosition: ElementsPosition.outside,
            majorTickStyle: MajorTickStyle(
              length: 12,
              thickness: 2,
              color: Colors.white.withOpacity(0.2),
            ),
            minorTickStyle: MinorTickStyle(
              length: 6,
              thickness: 1,
              color: Colors.white.withOpacity(0.1),
            ),
            minorTicksPerInterval: 1,
            interval: 10,
            axisLineStyle: const AxisLineStyle(
              thickness: 14,
              color: Colors.transparent,
              cornerStyle: CornerStyle.bothCurve,
            ),
            ranges: <GaugeRange>[
              GaugeRange(
                startValue: 0,
                endValue: 100,
                startWidth: 14,
                endWidth: 14,
                gradient: SweepGradient(
                  colors: [
                    gaugeColor.withOpacity(0.6),
                    gaugeColor,
                  ],
                  stops: const [0.0, 1.0],
                ),
              ),
            ],
            pointers: <GaugePointer>[
              MarkerPointer(
                value: normalizedValue,
                markerType: MarkerType.circle,
                markerWidth: 18,
                markerHeight: 18,
                color: gaugeColor,
                borderWidth: 4,
                borderColor: Colors.white,
                elevation: 4,
                enableAnimation: true,
                animationDuration: 1000,
                animationType: AnimationType.ease,
              ),
            ],
            annotations: <GaugeAnnotation>[
              GaugeAnnotation(
                widget: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      value.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    if (unit.isNotEmpty)
                      Text(
                        unit,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: textColor.withOpacity(0.7),
                        ),
                      ),
                    const SizedBox(height: 4),
                    if (label.isNotEmpty)
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 12,
                          color: textColor.withOpacity(0.5),
                        ),
                      ),
                  ],
                ),
                angle: 90,
                positionFactor: 0.0,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class GradientGauge extends StatelessWidget {
  final double percentage;
  final String title;
  final String subtitle;
  final List<Color> gradientColors;
  final Color backgroundColor;

  const GradientGauge({
    super.key,
    required this.percentage,
    required this.title,
    this.subtitle = '',
    this.gradientColors = const [Color(0xFFEF4444), Color(0xFFEAB308), Color(0xFF10B981)],
    this.backgroundColor = const Color(0xFF1D1E33),
  });

  @override
  Widget build(BuildContext context) {
    final normalized = percentage.clamp(0.0, 100.0);

    return Container(
      width: 270,
      height: 270,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 30,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: SfRadialGauge(
        enableLoadingAnimation: true,
        animationDuration: 1200,
        axes: <RadialAxis>[
          RadialAxis(
            minimum: 0,
            maximum: 100,
            startAngle: 135,
            endAngle: 45,
            radiusFactor: 0.85,
            showLabels: false,
            showTicks: true,
            ticksPosition: ElementsPosition.outside,
            majorTickStyle: MajorTickStyle(
              length: 12,
              thickness: 2,
              color: Colors.white.withOpacity(0.2),
            ),
            minorTickStyle: MinorTickStyle(
              length: 6,
              thickness: 1,
              color: Colors.white.withOpacity(0.1),
            ),
            minorTicksPerInterval: 1,
            interval: 10,
            axisLineStyle: const AxisLineStyle(
              thickness: 14,
              color: Colors.transparent,
              cornerStyle: CornerStyle.bothCurve,
            ),
            ranges: <GaugeRange>[
              GaugeRange(
                startValue: 0,
                endValue: 100,
                startWidth: 14,
                endWidth: 14,
                gradient: SweepGradient(
                  colors: gradientColors,
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ],
            pointers: <GaugePointer>[
              MarkerPointer(
                value: normalized,
                markerType: MarkerType.circle,
                markerWidth: 18,
                markerHeight: 18,
                color: _getColorForValue(normalized),
                borderWidth: 4,
                borderColor: Colors.white,
                elevation: 4,
                enableAnimation: true,
                animationDuration: 1200,
                animationType: AnimationType.ease,
              ),
            ],
            annotations: <GaugeAnnotation>[
              GaugeAnnotation(
                widget: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${percentage.toStringAsFixed(1)}%',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: _getColorForValue(normalized),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFE1E0FE),
                      ),
                    ),
                    if (subtitle.isNotEmpty)
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.white.withOpacity(0.5),
                        ),
                      ),
                  ],
                ),
                angle: 90,
                positionFactor: 0.0,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getColorForValue(double value) {
    if (value < 33) return gradientColors[0];
    if (value < 66) return gradientColors[1];
    return gradientColors[2];
  }
}

class CompactGauge extends StatelessWidget {
  final double value;
  final double maxValue;
  final String label;
  final Color color;

  const CompactGauge({
    super.key,
    required this.value,
    this.maxValue = 100,
    required this.label,
    this.color = const Color(0xFF10B981),
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: SfRadialGauge(
        axes: <RadialAxis>[
          RadialAxis(
            minimum: 0,
            maximum: maxValue,
            startAngle: 135,
            endAngle: 45,
            showLabels: false,
            showTicks: false,
            radiusFactor: 0.9,
            axisLineStyle: AxisLineStyle(
              thickness: 8,
              color: color.withOpacity(0.2),
              cornerStyle: CornerStyle.bothCurve,
            ),
            pointers: <GaugePointer>[
              RangePointer(
                value: value,
                width: 8,
                color: color,
                cornerStyle: CornerStyle.bothCurve,
              ),
            ],
            annotations: <GaugeAnnotation>[
              GaugeAnnotation(
                widget: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      value.toStringAsFixed(1),
                      style: TextStyle(
                        color: color,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      label,
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
                angle: 90,
                positionFactor: 0.0,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
