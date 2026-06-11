import 'package:equatable/equatable.dart';

import '../../domain/entities/product.dart';

enum ShopStatus { initial, loading, productsLoaded, purchaseSuccess, purchaseFailure }

class ShopState extends Equatable {
  const ShopState({this.status = ShopStatus.initial, this.products = const <StoreProduct>[], this.message});
  final ShopStatus status;
  final List<StoreProduct> products;
  final String? message;

  ShopState copyWith({ShopStatus? status, List<StoreProduct>? products, String? message}) => ShopState(
        status: status ?? this.status,
        products: products ?? this.products,
        message: message,
      );

  @override
  List<Object?> get props => <Object?>[status, products, message];
}
