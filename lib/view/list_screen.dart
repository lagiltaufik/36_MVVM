import 'package:dz36mvvm/viewModel/product_view_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProductViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: Builder(
        builder: (context) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (viewModel.error != null) {
            return Center(child: Text(viewModel.error!));
          }

          return ListView.separated(
            itemCount: viewModel.products.length,
            separatorBuilder: (context, index) => SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = viewModel.products[index];
              return ListTile(
                title: Text(item.title),
                subtitle: Text('Price: ${item.price}'),
              );
            },
          );
        },
      ),
    );
    ;
  }
}
