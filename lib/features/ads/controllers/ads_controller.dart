import 'package:flutter/material.dart';
import '../models/ad_model.dart';

class AdsController extends ChangeNotifier {
  List<AdModel> _ads = [];
  bool _isLoading = false;

  List<AdModel> get ads => _ads;
  bool get isLoading => _isLoading;

  AdsController() {
    _loadDummyData();
  }

  void _loadDummyData() {
    _isLoading = true;
    notifyListeners();

    // Simulating a delay and loading dummy data
    Future.delayed(const Duration(seconds: 1), () {
      _ads = [
        AdModel(
          id: '1',
          title: 'Summer Sale',
          description: 'Get 50% off on all products.',
          imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
          status: 'active',
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
        ),
        AdModel(
          id: '2',
          title: 'New Member Discount',
          description: 'Register now to receive a \$10 voucher.',
          imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30',
          status: 'inactive',
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
        ),
      ];
      _isLoading = false;
      notifyListeners();
    });
  }

  void addAd(AdModel ad) {
    _ads.add(ad);
    notifyListeners();
  }

  void deleteAd(String id) {
    _ads.removeWhere((ad) => ad.id == id);
    notifyListeners();
  }
}
