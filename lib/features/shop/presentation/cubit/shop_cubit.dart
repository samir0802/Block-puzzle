import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repositories/purchase_repository.dart';
import 'shop_state.dart';

class ShopCubit extends Cubit<ShopState> {
  ShopCubit(this._repository) : super(const ShopState());
  final PurchaseRepository _repository;

  Future<void> loadProducts() async {
    emit(state.copyWith(status: ShopStatus.loading));
    try {
      final products = await _repository.loadProducts();
      emit(state.copyWith(status: ShopStatus.productsLoaded, products: products));
    } catch (error) {
      emit(state.copyWith(status: ShopStatus.purchaseFailure, message: 'Unable to load products: $error'));
    }
  }

  Future<void> purchaseProduct(String productId) async {
    emit(state.copyWith(status: ShopStatus.loading));
    try {
      final success = await _repository.purchaseProduct(productId);
      emit(state.copyWith(status: success ? ShopStatus.purchaseSuccess : ShopStatus.purchaseFailure, message: success ? 'Purchase complete.' : 'Purchase was not completed.'));
    } catch (error) {
      emit(state.copyWith(status: ShopStatus.purchaseFailure, message: 'Purchase failed: $error'));
    }
  }

  Future<void> restorePurchases() async {
    emit(state.copyWith(status: ShopStatus.loading));
    try {
      final restored = await _repository.restorePurchases();
      emit(state.copyWith(status: restored ? ShopStatus.purchaseSuccess : ShopStatus.purchaseFailure, message: restored ? 'Purchases restored.' : 'No purchases found.'));
    } catch (error) {
      emit(state.copyWith(status: ShopStatus.purchaseFailure, message: 'Restore failed: $error'));
    }
  }
}
