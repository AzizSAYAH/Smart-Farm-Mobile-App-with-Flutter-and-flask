import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_farming/crop_prediction/crop_predictHome.dart';
import 'package:smart_farming/iot_control/iot_control.dart';
import 'package:smart_farming/authentication/login.dart';
import '../cost_estimation/cost_estimation.dart';
import '../pest_classification/pest_identification.dart';
import '../weed_classification/weed_identification.dart';
import '../weather/weather.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> imagePaths = [
    'assets/images/crop.png',
    'assets/images/weedicon.png',
    'assets/images/pesticon.png',
    'assets/images/cost.png',
    'assets/images/iot-modified.png',
    'assets/images/weather.png',
  ];

  final List<String> pageNames = [
    'Crop Prediction',
    'Weed Identification',
    'Pest Identification',
    'Cost Estimation',
    'Greenhouse Control',
    'Weekly Weather',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home Page'),
        actions: [
          PopupMenuButton<String>(
            child: Icon(Icons.more_vert),
            onSelected: (value) async {
              if (value == 'logout') {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('isLoggedIn', false);
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                );
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'points', child: Text('Points')),
              PopupMenuItem(value: 'logout', child: Text('Logout')),
            ],
          ),
        ],
      ),
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset('assets/images/nell.jpg', fit: BoxFit.cover),
          ),
          // Dark overlay
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.3)),
          ),
          // Center content
          Center(
            child: Container(
              width: MediaQuery.of(context).size.width * 0.9,
              height: MediaQuery.of(context).size.height * 0.7,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: AssetImage('assets/images/cover.jpeg'),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.5),
                    BlendMode.dstATop,
                  ),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0), // slightly less padding
                child: Column(
                  children: [
                    Text(
                      'Services',
                      style: GoogleFonts.roboto(
                        color: Colors.white,
                        fontSize: 22, // slightly bigger
                      ),
                    ),
                    SizedBox(height: 20), // more space between heading and grid
                    Expanded(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2, // Two columns
                          crossAxisSpacing: 16, // Space between columns
                          mainAxisSpacing: 16, // Space between rows
                        ),
                        itemCount: imagePaths.length,
                        itemBuilder: (_, i) => _buildGridItem(context, i),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridItem(BuildContext context, int index) {
    return GestureDetector(
      onTap: () => _navigateToPage(context, index),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        color: Colors.black.withOpacity(0.7),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePaths[index],
              width: 50,    // smaller icon
              height: 50,   // Adjusted for consistency
            ),
            SizedBox(height: 10), // space between image and text
            Text(
              pageNames[index],
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSansArmenian(
                color: Colors.white,
                fontSize: 14, // readable font size
                shadows: [
                  Shadow(
                    blurRadius: 10,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToPage(BuildContext context, int index) {
    Widget page;
    switch (index) {
      case 0:
        page = CropPredictionHome();
        break;
      case 1:
        page = WeedIdentificationPage();
        break;
      case 2:
        page = PestIdentificationPage();
        break;
      case 3:
        page = CostEstimationPage();
        break;
      case 4:
        page = IoTControlPage();
        break;
      case 5:
        page = WeatherPage();
        break;
      default:
        return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }
}
