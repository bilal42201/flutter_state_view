import 'dart:async';

import 'package:flutter/material.dart';
import 'package:state_view/state_view.dart';

void main() {
  runApp(const StateViewExampleApp());
}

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
            ),
          ),
        ],
      ),
      home: const ExampleHomePage(),
    );
  }
}

class ExampleHomePage extends StatefulWidget {
  const ExampleHomePage({super.key});

  @override
  State<ExampleHomePage> createState() => _ExampleHomePageState();
}

class _ExampleHomePageState extends State<ExampleHomePage> {
  ViewState _state = ViewState.loading;
  List<String> _users = const [];
  Object? _error;
  bool _overlay = false;
  StateTransition _transition = StateTransition.fade;

  final _controller = StateController<List<String>>();

  @override
  void initState() {
    super.initState();
    _load();
    _controller.loading();
    Future<void>.delayed(const Duration(seconds: 1), () {
      _controller.success(['Riverpod', 'Bloc', 'Provider']);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _state = ViewState.loading;
      _error = null;
    });
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) {
      return;
    }
    setState(() => _state = ViewState.success);
    _users = ['Alice', 'Bob', 'Charlie'];
  }

  Future<void> _refresh() async {
    if (_overlay) {
      setState(() => _state = ViewState.loading);
    }
    await Future<void>.delayed(const Duration(milliseconds: 600));
    if (!mounted) {
      return;
    }
    setState(() {
      _state = ViewState.success;
      _users = [..._users, 'Diana ${DateTime.now().second}'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('state_view'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Declarative'),
              Tab(text: 'Controller'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _DeclarativeTab(
              state: _state,
              users: _users,
              error: _error,
              overlay: _overlay,
              transition: _transition,
              onRefresh: _refresh,
              onRetry: _load,
            ),
            ControlledStateView<List<String>>(
              controller: _controller,
              builder: (context, items) => ListView.builder(
                itemCount: items.length,
                itemBuilder: (_, i) => ListTile(title: Text(items[i])),
              ),
              empty: StateEmpty.noData(),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                FilledButton(
                  onPressed: () => setState(() {
                    _state = ViewState.loading;
                    _overlay = false;
                  }),
                  child: const Text('Loading'),
                ),
                FilledButton(
                  onPressed: () => setState(() {
                    _state = ViewState.success;
                    _users = ['Alice', 'Bob'];
                  }),
                  child: const Text('Success'),
                ),
                FilledButton(
                  onPressed: () => setState(() {
                    _state = ViewState.success;
                    _users = [];
                  }),
                  child: const Text('Empty'),
                ),
                FilledButton(
                  onPressed: () => setState(() {
                    _state = ViewState.error;
                    _error = Exception('Network');
                  }),
                  child: const Text('Error'),
                ),
                FilledButton(
                  onPressed: () => setState(() {
                    _state = ViewState.loading;
                    _overlay = true;
                    _users = ['Alice', 'Bob'];
                  }),
                  child: const Text('Overlay'),
                ),
                DropdownButton<StateTransition>(
                  value: _transition,
                  onChanged: (v) => setState(() => _transition = v!),
                  items: StateTransition.values
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(e.name),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DeclarativeTab extends StatelessWidget {
  const _DeclarativeTab({
    required this.state,
    required this.users,
    required this.error,
    required this.overlay,
    required this.transition,
    required this.onRefresh,
    required this.onRetry,
  });

  final ViewState state;
  final List<String> users;
  final Object? error;
  final bool overlay;
  final StateTransition transition;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return StateView<List<String>>(
      state: state,
      data: users,
      overlayLoading: overlay,
      transition: transition,
      onRefresh: onRefresh,
      onRetry: onRetry,
      loading: StateLoading.dots(),
      errorBuilder: (context, err) => StateError.network(
        onRetry: onRetry,
        error: err,
      ),
      empty: StateEmpty.noSearchResults(),
      builder: (context, data) => ListView.builder(
        itemCount: data.length,
        itemBuilder: (_, i) => ListTile(
          leading: CircleAvatar(child: Text('${i + 1}')),
          title: Text(data[i]),
        ),
      ),
    );
  }
}
