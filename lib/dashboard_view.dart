import 'package:flutter/material.dart';
import 'widgets/sidebar.dart';
import 'widgets/header.dart';
import 'features/ads/view/ads_view.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F1E),
      body: Row(
        children: [
          // Sidebar
          Sidebar(
            selectedIndex: _selectedIndex,
            onItemSelected: (index) {
              setState(() => _selectedIndex = index);
            },
          ),
          
          // Main Content Area
          Expanded(
            child: Column(
              children: [
                Header(title: _getTitle()),
                Expanded(
                  child: _buildBody(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return const Center(
          child: Text(
            'dashboard',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        );
      case 1:
        return const AdsView();
      default:
        return Center(
          child: Text(
            _getContentText(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
        );
    }
  }

  String _getTitle() {
    switch (_selectedIndex) {
      case 0:
        return 'Dashboard Overview';
      case 1:
        return 'Advertisements';
      case 2:
        return 'Analytics';
      case 3:
        return 'Customers';
      case 4:
        return 'Settings';
      default:
        return 'Revo Dashboard';
    }
  }

  String _getContentText() {
    switch (_selectedIndex) {
      case 0:
        return 'dashboard';
      case 1:
        return 'ads';
      case 2:
        return 'analytics';
      case 3:
        return 'customers';
      case 4:
        return 'settings';
      default:
        return 'dashboard';
    }
  }
}
