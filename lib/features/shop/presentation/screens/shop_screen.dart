import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/shop_cubit.dart';
import '../cubit/shop_state.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});
  static const routeName = '/shop';

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<ShopCubit>().loadProducts());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ShopCubit, ShopState>(
      listener: (context, state) {
        if (state.message != null) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message!)));
      },
      builder: (context, state) => Scaffold(
        appBar: AppBar(title: const Text('Shop'), actions: <Widget>[TextButton(onPressed: () => context.read<ShopCubit>().restorePurchases(), child: const Text('Restore'))]),
        body: state.status == ShopStatus.loading
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: state.products.length,
                itemBuilder: (context, index) {
                  final product = state.products[index];
                  return Card(
                    child: ListTile(
                      title: Text(product.title),
                      subtitle: Text(product.description),
                      trailing: FilledButton(onPressed: () => context.read<ShopCubit>().purchaseProduct(product.id), child: Text(product.price)),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
