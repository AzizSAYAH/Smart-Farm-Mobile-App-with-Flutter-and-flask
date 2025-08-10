import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_farming/crop_prediction/Automatic_climate.dart';
import 'package:smart_farming/crop_prediction/Automatic_crop.dart';
import 'package:smart_farming/crop_prediction/crop_prediction.dart';

class CropPredictionHome extends StatefulWidget {
  const CropPredictionHome({super.key});

  @override
  State<CropPredictionHome> createState() => _CropPredictionHomeState();
}

class _CropPredictionHomeState extends State<CropPredictionHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Crop Prediction Home")),
      body: Stack(
        children: [
          // Full‐screen background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/your_background.jpg', // <-- your image here
              fit: BoxFit.cover,
            ),
          ),

          // Optional dark overlay to make text/buttons pop
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.4)),
          ),

          // Your centered button column
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildButton(
                    label: 'Crop Prediction Manual',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CropPredictionPage()),
                    ),
                  ),
                  SizedBox(height: 20),
                  _buildButton(
                    label: 'Crop Prediction Automatic',
                    subText: 'By soil conditions',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CropPredictionAuto()),
                    ),
                  ),
                  SizedBox(height: 20),
                  _buildButton(
                    label: 'Crop Prediction Automatic',
                    subText: 'By climatic conditions',
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CropAutomaticClimate()),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildButton({
    required String label,
    required VoidCallback onTap,
    String? subText,
  }) {
    return SizedBox(
      width: 300,
      height: 70,
      child: Stack(
        children: [
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black87,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: onTap,
            child: Center(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: GoogleFonts.getFont(
                  'Didact Gothic',
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
          if (subText != null)
            Positioned(
              bottom: 6,
              right: 12,
              child: Text(
                subText,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
