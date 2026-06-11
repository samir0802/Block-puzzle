import 'dart:io';

import 'package:purchases_flutter/purchases_flutter.dart';

import '../core/constants/app_constants.dart';
import '../features/shop/domain/entities/product.dart';

class PurchaseService {
  Future<void> initialize() async {
    final apiKey = Platform.isIOS ? AppConstants.revenueCatAppleApiKey : AppConstants.revenueCatGoogleApiKey;
    if (apiKey.isEmpty) return;
    try {
      await Purchases.configure(PurchasesConfiguration(apiKey));
    } catch (_) {
      // Native store services are unavailable in tests and unsupported platforms.
    }
  }

  Future<List<StoreProduct>> fetchProducts() async {
    try {
      final offerings = await Purchases.getOfferings();
      final current = offerings.current;
      if (current != null && current.availablePackages.isNotEmpty) {
        return current.availablePackages.map((package) {
          final product = package.storeProduct;
          return StoreProduct(id: product.identifier, title: product.title, description: product.description, price: product.priceString);
        }).toList();
      }
    } catch (_) {}
    return const <StoreProduct>[
      StoreProduct(id: AppConstants.removeAdsProductId, title: 'Remove Ads', description: 'Permanently hide banner, interstitial, and rewarded ads.', price: r'$4.99'),
      StoreProduct(id: AppConstants.extraLifePackProductId, title: 'Extra Life Pack', description: 'Three extra lives for future sessions.', price: r'$0.99'),
      StoreProduct(id: AppConstants.hintPackProductId, title: 'Hint Pack', description: 'Ten placement hints.', price: r'$0.99'),
    ];
  }

  Future<bool> purchase(String productId) async {
    try {
      final offerings = await Purchases.getOfferings();
      for (final package in offerings.current?.availablePackages ?? <Package>[]) {
        if (package.storeProduct.identifier == productId) {
          final info = await Purchases.purchasePackage(package);
          return info.entitlements.active.containsKey(AppConstants.premiumEntitlement) || productId != AppConstants.removeAdsProductId;
        }
      }
    } catch (_) {}
    return false;
  }

  Future<bool> restorePurchases() async {
    try {
      final info = await Purchases.restorePurchases();
      return info.entitlements.active.containsKey(AppConstants.premiumEntitlement);
    } catch (_) {
      return false;
    }
  }
}
