import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/ads_controller.dart';

class AdsView extends StatelessWidget {
  const AdsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdsController>(
      builder: (context, controller, child) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'ads',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              if (controller.isLoading)
                const CircularProgressIndicator(color: Colors.deepPurpleAccent)
              else
                Text(
                  'Loaded ${controller.ads.length} ads',
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 16,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
