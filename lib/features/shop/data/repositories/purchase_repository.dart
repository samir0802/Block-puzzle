import '../../../../services/purchase_service.dart';
import '../../domain/entities/product.dart';

class PurchaseRepository {
  PurchaseRepository(this._purchaseService);
  final PurchaseService _purchaseService;

  Future<List<StoreProduct>> loadProducts() => _purchaseService.fetchProducts();
  Future<bool> purchaseProduct(String productId) => _purchaseService.purchase(productId);
  Future<bool> restorePurchases() => _purchaseService.restorePurchases();
}
