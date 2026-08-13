import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class DetailedCircularGauge extends StatefulWidget {
  final double currentValue;
  final double highLimit;
  final double targetValue;
  final double lowLimit;
  final double minValue;
  final double maxValue;
  final String unit;
  final bool showLabels;
  final double minRange;
  final double maxRange;

  const DetailedCircularGauge({
    super.key,
    required this.currentValue,
    required this.highLimit,
    required this.targetValue,
    required this.lowLimit,
    this.minValue = 0,
    this.maxValue = 100,
    this.unit = '',
    this.showLabels = true,
    required this.minRange,
    required this.maxRange,
  });

  @override
  State<DetailedCircularGauge> createState() => _DetailedCircularGaugeState();
}

class _DetailedCircularGaugeState extends State<DetailedCircularGauge> {
  static const Color primaryOrange = Color(0xFFFF5A00);
  static const Color limitPink = Color(0xFFE91E63);
  static const Color targetGreen = Color(0xFF16A34A);
  static const Color rangeBlue = Color(0xFF2563EB);

  @override
  Widget build(BuildContext context) {
    final normalizedCurrent = ((widget.currentValue - widget.minValue) /
            (widget.maxValue - widget.minValue) *
            100)
        .clamp(3.0, 97.0);

    final normalizedLowLimit = ((widget.lowLimit - widget.minValue) /
            (widget.maxValue - widget.minValue) *
            100)
        .clamp(0.0, 100.0);

    final normalizedTarget = ((widget.targetValue - widget.minValue) /
            (widget.maxValue - widget.minValue) *
            100)
        .clamp(0.0, 100.0);

    final normalizedHighLimit = ((widget.highLimit - widget.minValue) /
            (widget.maxValue - widget.minValue) *
            100)
        .clamp(0.0, 95.0);

    final lowLimitAngle = 135 + (normalizedLowLimit / 100) * 270;
    final targetAngle = 135 + (normalizedTarget / 100) * 270;
    final highLimitAngle = 135 + (normalizedHighLimit / 100) * 270;

    return Container(
      width: 270,
      height: 270,
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A2E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: SfRadialGauge(
        enableLoadingAnimation: true,
        animationDuration: 800,
        axes: <RadialAxis>[
          RadialAxis(
            minimum: 0,
            maximum: 100,
            startAngle: 135,
            endAngle: 45,
            radiusFactor: 0.80,
            showLabels: false,
            showTicks: true,
            ticksPosition: ElementsPosition.outside,
            majorTickStyle: MajorTickStyle(
              length: 20,
              thickness: 2,
              color: Colors.grey.withOpacity(0.5),
            ),
            minorTickStyle: MinorTickStyle(
              length: 12,
              thickness: 1,
              color: Colors.grey.withOpacity(0.3),
            ),
            minorTicksPerInterval: 1,
            interval: 10,
            axisLineStyle: const AxisLineStyle(
              thickness: 16,
              color: Colors.transparent,
              cornerStyle: CornerStyle.bothCurve,
            ),
            ranges: <GaugeRange>[
               GaugeRange(
                startValue: 0,
                endValue: 100,
                startWidth: 16,
                endWidth: 16,
                gradient: SweepGradient(
                  colors: [Color(0xFF0EA5E9), Color(0xFF1D4ED8)],
                  stops: [0.0, 1.0],
                ),
              ),
            ],
            pointers: <GaugePointer>[
              MarkerPointer(
                value: normalizedCurrent,
                markerType: MarkerType.circle,
                markerWidth: 16,
                markerHeight: 16,
                color: primaryOrange,
                borderWidth: 4,
                borderColor: Colors.white,
                elevation: 4,
                enableAnimation: true,
                animationDuration: 800,
                animationType: AnimationType.ease,
              ),
              MarkerPointer(
                value: normalizedLowLimit,
                markerType: MarkerType.triangle,
                markerWidth: 14,
                markerHeight: 14,
                color: limitPink,
                enableAnimation: true,
                animationDuration: 800,
                animationType: AnimationType.ease,
                offsetUnit: GaugeSizeUnit.factor,
                markerOffset: -0.12,
              ),
              MarkerPointer(
                value: normalizedTarget,
                markerType: MarkerType.triangle,
                markerWidth: 14,
                markerHeight: 14,
                color: targetGreen,
                enableAnimation: true,
                animationDuration: 800,
                animationType: AnimationType.ease,
                offsetUnit: GaugeSizeUnit.factor,
                markerOffset: -0.12,
              ),
              MarkerPointer(
                value: normalizedHighLimit,
                markerType: MarkerType.triangle,
                markerWidth: 14,
                markerHeight: 14,
                color: limitPink,
                enableAnimation: true,
                animationDuration: 800,
                animationType: AnimationType.ease,
                offsetUnit: GaugeSizeUnit.factor,
                markerOffset: -0.12,
              ),
            ],
            annotations: <GaugeAnnotation>[
              GaugeAnnotation(
                widget: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.currentValue.toStringAsFixed(2),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: primaryOrange,
                      ),
                    ),
                    Text(
                      widget.unit.isNotEmpty ? widget.unit : '',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: primaryOrange,
                        decoration: TextDecoration.underline,
                        decorationColor: primaryOrange,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: primaryOrange,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'Current',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: primaryOrange,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                angle: 90,
                positionFactor: 0.0,
              ),
              GaugeAnnotation(
                widget: Text(
                  'Low ${widget.lowLimit.toStringAsFixed(1)}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: limitPink,
                  ),
                ),
                angle: lowLimitAngle,
                positionFactor: 1.20,
              ),
              GaugeAnnotation(
                widget: Text(
                  'Target ${widget.targetValue.toStringAsFixed(1)}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: targetGreen,
                  ),
                ),
                angle: targetAngle,
                positionFactor: 1.10,
              ),
              GaugeAnnotation(
                widget: Text(
                  'High ${widget.highLimit.toStringAsFixed(1)}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: limitPink,
                  ),
                ),
                angle: highLimitAngle,
                positionFactor: 1.20,
              ),
              GaugeAnnotation(
                widget: Transform.rotate(
                  angle: -1.40,
                  child: Icon(
                    Icons.play_arrow,
                    color: rangeBlue,
                    size: 28,
                  ),
                ),
                angle: 133,
                positionFactor: 0.74,
              ),
              GaugeAnnotation(
                widget: Transform.rotate(
                  angle: -1.80,
                  child: Icon(
                    Icons.play_arrow,
                    color: rangeBlue,
                    size: 28,
                  ),
                ),
                angle: 47.70,
                positionFactor: 0.73,
              ),
              GaugeAnnotation(
                widget: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.minRange.toStringAsFixed(0),
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: rangeBlue,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(right: 17),
                      child: Text(
                        "Min Range",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          color: rangeBlue,
                        ),
                      ),
                    ),
                  ],
                ),
                angle: 112,
                positionFactor: 0.73,
              ),
              GaugeAnnotation(
                widget: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      widget.maxRange.toStringAsFixed(0),
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: rangeBlue,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(left: 19),
                      child: Text(
                        'Max Range',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          color: rangeBlue,
                        ),
                      ),
                    ),
                  ],
                ),
                angle: 69,
                positionFactor: 0.71,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
