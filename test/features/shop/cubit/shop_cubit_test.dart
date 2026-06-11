import 'package:block_puzzle_mania/features/shop/data/repositories/purchase_repository.dart';
import 'package:block_puzzle_mania/features/shop/domain/entities/product.dart';
import 'package:block_puzzle_mania/features/shop/presentation/cubit/shop_cubit.dart';
import 'package:block_puzzle_mania/features/shop/presentation/cubit/shop_state.dart';
import 'package:block_puzzle_mania/services/purchase_service.dart';
import 'package:flutter_test/flutter_test.dart';

class FakePurchaseService extends PurchaseService {
  @override
  Future<List<StoreProduct>> fetchProducts() async => const <StoreProduct>[StoreProduct(id: 'remove_ads', title: 'Remove Ads', description: 'No ads', price: r'$4.99')];
  @override
  Future<bool> purchase(String productId) async => true;
  @override
  Future<bool> restorePurchases() async => true;
}

void main() {
  test('loads products', () async {
    final cubit = ShopCubit(PurchaseRepository(FakePurchaseService()));
    await cubit.loadProducts();
    expect(cubit.state.status, ShopStatus.productsLoaded);
    expect(cubit.state.products, isNotEmpty);
  });

  test('purchases product', () async {
    final cubit = ShopCubit(PurchaseRepository(FakePurchaseService()));
    await cubit.purchaseProduct('remove_ads');
    expect(cubit.state.status, ShopStatus.purchaseSuccess);
  });

  test('restores purchases', () async {
    final cubit = ShopCubit(PurchaseRepository(FakePurchaseService()));
    await cubit.restorePurchases();
    expect(cubit.state.status, ShopStatus.purchaseSuccess);
  });
}
