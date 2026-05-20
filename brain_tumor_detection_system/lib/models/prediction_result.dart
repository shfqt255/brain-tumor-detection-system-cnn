// lib/models/prediction_result.dart
// Data model representing the API response from the backend

class PredictionResult {
  final String prediction;  // e.g. "glioma", "no_tumor"
  final double confidence;  // e.g. 98.21

  const PredictionResult({
    required this.prediction,
    required this.confidence,
  });

  /// Factory constructor to parse JSON from the API response
  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    return PredictionResult(
      prediction: (json['prediction'] as String? ?? 'unknown').toLowerCase(),
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
    );
  }

  /// Convert back to JSON (useful for debugging/logging)
  Map<String, dynamic> toJson() => {
        'prediction': prediction,
        'confidence': confidence,
      };

  /// Returns true if the scan shows no tumor
  bool get isHealthy =>
      prediction == 'no_tumor' || prediction == 'notumor';

  /// Returns a human-friendly version of the prediction label
  String get displayName {
    switch (prediction) {
      case 'glioma':
        return 'Glioma Tumor';
      case 'meningioma':
        return 'Meningioma Tumor';
      case 'pituitary':
        return 'Pituitary Tumor';
      case 'no_tumor':
      case 'notumor':
        return 'No Tumor Detected';
      default:
        // Capitalize first letter for any other labels
        return prediction.isNotEmpty
            ? '${prediction[0].toUpperCase()}${prediction.substring(1)}'
            : 'Unknown';
    }
  }

  /// Returns confidence as a formatted string (e.g. "98.21%")
  String get confidenceDisplay =>
      '${confidence.toStringAsFixed(2)}%';

  @override
  String toString() =>
      'PredictionResult(prediction: $prediction, confidence: $confidence)';
}
