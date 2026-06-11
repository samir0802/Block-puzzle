import 'package:equatable/equatable.dart';

class StoreProduct extends Equatable {
  const StoreProduct({required this.id, required this.title, required this.description, required this.price});
  final String id;
  final String title;
  final String description;
  final String price;
  @override
  List<Object?> get props => <Object?>[id, title, description, price];
}
