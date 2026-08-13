# Flutter Circular Gauge Widget 📊

A professional Flutter circular gauge widget with multiple marker support, dynamic labels, and customizable styling. Perfect for dashboards, analytics, and data visualization apps. If you found this useful, drop a ⭐️ on the repo!

## ✨ Features

- **Multiple Markers**: Display current value, high/low limits, and target markers
- **Dynamic Labels**: Labels automatically position at marker locations on the arc
- **Range Indicators**: Min/Max range markers with arrow icons
- **Smooth Animations**: Built-in loading animations and transitions
- **Dark Theme Ready**: Beautiful dark background with vibrant colors
- **Fully Customizable**: Colors, values, units, and styling options
- **Multiple Gauge Types**: Detailed, Simple, Gradient, and Compact variants

## 🎯 Preview

The detailed gauge shows:
- **Current Value** (Orange circle marker) - Main data point
- **High Limit** (Pink triangle) - Upper threshold
- **Target** (Green triangle) - Goal or setpoint
- **Low Limit** (Pink triangle) - Lower threshold
- **Min/Max Range** (Blue arrows) - Data boundaries

## 📦 Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  syncfusion_flutter_gauges: ^28.1.33
```

## 🚀 Usage

### Detailed Circular Gauge

```dart
import 'package:circularguage_ui_widget/detailed_gauge_widget.dart';

DetailedCircularGauge(
  currentValue: 1329.50,
  highLimit: 1450.0,
  targetValue: 1325.0,
  lowLimit: 1280.0,
  minValue: 1200.0,
  maxValue: 1600.0,
  unit: '₹',
  minRange: 1200.0,
  maxRange: 1600.0,
)
```

### Simple Circular Gauge

```dart
import 'package:circularguage_ui_widget/shareable_gauge_widget.dart';

SimpleCircularGauge(
  value: 75.5,
  minValue: 0,
  maxValue: 100,
  label: 'Progress',
  unit: '%',
  gaugeColor: Color(0xFF10B981),
)
```

### Gradient Gauge

```dart
GradientGauge(
  percentage: 12.5,
  title: 'PROFIT',
  subtitle: '+₹2580',
  gradientColors: [
    Color(0xFFEF4444),
    Color(0xFFEAB308),
    Color(0xFF10B981),
  ],
)
```

### Compact Gauge

```dart
CompactGauge(
  value: 78,
  maxValue: 100,
  label: 'Memory',
  color: Color(0xFFF59E0B),
)
```

## 🎨 Customization

### DetailedCircularGauge Properties

| Property | Type | Description |
|----------|------|-------------|
| `currentValue` | `double` | Current/main value to display |
| `highLimit` | `double` | Upper limit threshold |
| `targetValue` | `double` | Target or goal value |
| `lowLimit` | `double` | Lower limit threshold |
| `minValue` | `double` | Minimum gauge value (default: 0) |
| `maxValue` | `double` | Maximum gauge value (default: 100) |
| `unit` | `String` | Unit symbol (e.g., '₹', '%', '$') |
| `minRange` | `double` | Minimum range boundary marker |
| `maxRange` | `double` | Maximum range boundary marker |
| `showLabels` | `bool` | Show/hide marker labels (default: true) |

## 🎯 Use Cases

- **Finance Apps** - Stock prices, portfolio values, trading metrics
- **Analytics Dashboards** - KPIs, progress tracking, performance metrics
- **IoT Dashboards** - Sensor readings, temperature, pressure gauges
- **System Monitoring** - CPU, memory, disk usage
- **Health & Fitness** - Heart rate, steps, calories, goals

## 🎨 Color Scheme

The widget uses a carefully selected color palette:
- **Primary Orange** (`#FF5A00`) - Current value
- **Limit Pink** (`#E91E63`) - High/Low limits
- **Target Green** (`#16A34A`) - Target marker
- **Range Blue** (`#2563EB`) - Min/Max range
- **Dark Background** (`#1A1A2E`) - Card background
- **Blue Gradient Arc** - Gauge track

## 📱 Example App

Run the example app to see all gauge variants:

```bash
cd example
flutter run
```

## 🔧 Requirements

- Flutter SDK: >=3.0.0
- Dart SDK: >=3.0.0
- syncfusion_flutter_gauges: ^28.1.33

## 📄 License

This project is open source and available under the MIT License.

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

## 📧 Contact

For questions or feedback, feel free to reach out or open an issue.

---

Made with ❤️ using Flutter & Syncfusion Gauges
