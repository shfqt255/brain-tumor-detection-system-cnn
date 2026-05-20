import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TumorClass {
  final String label;
  final Color color;
  final Color bgColor;
  final IconData icon;
  final String description;

  const TumorClass({
    required this.label,
    required this.color,
    required this.bgColor,
    required this.icon,
    required this.description,
  });
}

const Map<String, TumorClass> kTumorClasses = {
  'glioma': TumorClass(
    label: 'Glioma',
    color: Color(0xFFFF6B6B),
    bgColor: Color(0xFF2A1010),
    icon: Icons.crisis_alert,
    description: 'Tumor originating in glial cells',
  ),
  'meningioma': TumorClass(
    label: 'Meningioma',
    color: Color(0xFFFFB347),
    bgColor: Color(0xFF2A1A00),
    icon: Icons.warning_amber_rounded,
    description: 'Tumor arising from the meninges',
  ),
  'pituitary': TumorClass(
    label: 'Pituitary',
    color: Color(0xFF7C4DFF),
    bgColor: Color(0xFF180A2A),
    icon: Icons.bubble_chart,
    description: 'Tumor in the pituitary gland',
  ),
  'notumor': TumorClass(
    label: 'No Tumor',
    color: Color(0xFF00E5A0),
    bgColor: Color(0xFF0A2A1A),
    icon: Icons.check_circle_outline,
    description: 'No tumor detected',
  ),
  'no tumor': TumorClass(
    label: 'No Tumor',
    color: Color(0xFF00E5A0),
    bgColor: Color(0xFF0A2A1A),
    icon: Icons.check_circle_outline,
    description: 'No tumor detected',
  ),
};

TumorClass _resolve(String className) {
  final key = className.toLowerCase().trim();
  return kTumorClasses[key] ??
      TumorClass(
        label: className,
        color: const Color(0xFF00E5FF),
        bgColor: const Color(0xFF0A1A2A),
        icon: Icons.science_outlined,
        description: 'Prediction result',
      );
}

class ResultCard extends StatelessWidget {
  final String result;
  const ResultCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    // Parse JSON response
    String className = result;
    double? confidence;

    try {
      final json = jsonDecode(result);
      if (json is Map) {
        className = (json['class'] ??
                json['label'] ??
                json['prediction'] ??
                json['result'] ??
                result)
            .toString();
        final rawConf = json['confidence'] ?? json['score'] ?? json['prob'];
        if (rawConf != null) {
          confidence = (rawConf as num).toDouble();
          if (confidence > 1.0) confidence = confidence / 100.0;
        }
      }
    } catch (_) {
      // Plain string result — use as-is
      className = result.replaceAll('"', '');
    }

    final tc = _resolve(className);
    final confPercent =
        confidence != null ? (confidence * 100).toStringAsFixed(1) : null;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - value)),
          child: child,
        ),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: tc.bgColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: tc.color.withOpacity(0.35), width: 1.5),
        ),
        child: Column(
          children: [
            // ── Top: class name ─────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Label row
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: tc.color.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(tc.icon, color: tc.color, size: 22),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'DIAGNOSIS',
                              style: TextStyle(
                                fontSize: 10,
                                letterSpacing: 3,
                                color: tc.color.withOpacity(0.6),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              tc.label.toUpperCase(),
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w900,
                                color: tc.color,
                                letterSpacing: 2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Copy button
                      IconButton(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: result));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Copied to clipboard'),
                              backgroundColor: tc.color.withOpacity(0.85),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.copy_outlined, size: 16),
                        color: Colors.white30,
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Description
                  Text(
                    tc.description,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white38,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),

            // ── Divider ─────────────────────────────────────────────
            Divider(color: tc.color.withOpacity(0.15), height: 1),

            // ── Bottom: confidence bar ───────────────────────────────
            if (confidence != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'CONFIDENCE',
                          style: TextStyle(
                            fontSize: 10,
                            letterSpacing: 3,
                            color: Colors.white38,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '$confPercent%',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: tc.color,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Animated bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0.0, end: confidence),
                        duration: const Duration(milliseconds: 900),
                        curve: Curves.easeOutCubic,
                        builder: (_, val, __) => LinearProgressIndicator(
                          value: val,
                          minHeight: 8,
                          backgroundColor: Colors.white10,
                          valueColor: AlwaysStoppedAnimation<Color>(tc.color),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
