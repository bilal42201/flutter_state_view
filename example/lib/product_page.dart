import 'package:material_ui/material_ui.dart';
import 'package:smart_state_view/smart_state_view.dart';

/// Supply an asynchronous loader to try initial loading, refresh and retry.
class ProductPage extends StatefulWidget {
  const ProductPage({super.key, required this.fetchProducts});

  final Future<List<String>> Function() fetchProducts;

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  final _controller = StateController<List<String>>();
  int _request = 0;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final request = ++_request;
    _controller.loading();
    final List<String> products;
    try {
      products = await widget.fetchProducts();
    } catch (error) {
      if (mounted && request == _request) {
        _controller.error(error);
      }
      return;
    }
    if (mounted && request == _request) {
      _controller.success(products);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Products')),
      body: ControlledStateView<List<String>>(
        controller: _controller,
        onRetry: _loadProducts,
        onRefresh: _loadProducts,
        builder: (context, products) => ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: products.length,
          itemBuilder: (context, index) =>
              ListTile(title: Text(products[index])),
        ),
      ),
    );
  }
}
