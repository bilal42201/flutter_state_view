import 'package:material_ui/material_ui.dart';
import 'package:smart_state_view/smart_state_view.dart';

import 'demo_pages.dart';

void main() {
  runApp(const StateViewExampleApp());
}

/// Example application for the [state_view] package.
class StateViewExampleApp extends StatelessWidget {
  const StateViewExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'state_view example',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        extensions: const [
          StateViewThemeExtension(
            data: StateViewTheme(
              borderRadius: 16,
              spacing: 12,
              backgroundColor: Color(0xFFF8F9FC),
            ),
          ),
        ],
      ),
      home: const ExampleHomePage(),
    );
  }
}

/// Home with tabs for declarative, controller, gallery, and overlay demos.
class ExampleHomePage extends StatefulWidget {
  const ExampleHomePage({super.key});

  @override
  State<ExampleHomePage> createState() => _ExampleHomePageState();
}

class _ExampleHomePageState extends State<ExampleHomePage> {
  int _request = 0;
  final _controller = StateController<List<String>>();

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    final request = ++_request;
    _controller.loading();
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (mounted && request == _request) {
      _controller.success(['Bloc', 'Riverpod', 'Provider', 'GetX']);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('state_view'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Controller'),
              Tab(text: 'Gallery'),
              Tab(text: 'Overlay'),
              Tab(text: 'Built-ins'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            ControlledStateView<List<String>>(
              controller: _controller,
              onRetry: _loadItems,
              onRefresh: _loadItems,
              builder: (context, items) => ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                itemCount: items.length,
                itemBuilder: (_, i) => ListTile(title: Text(items[i])),
              ),
              empty: StateEmpty.noData(),
              errorBuilder: (context, error) =>
                  StateError.unknown(onRetry: _loadItems),
            ),
            const DemoGalleryPage(),
            const OverlayDemoPage(),
            const BuiltinStatesPage(),
          ],
        ),
      ),
    );
  }
}
