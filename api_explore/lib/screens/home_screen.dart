import 'package:flutter/material.dart';

import 'dog_gallery_screen.dart';
import 'post_screen.dart';

/// Tela raiz do app: alterna entre a aba de Post e a galeria de
/// cães usando uma NavigationBar (Material 3) na parte inferior.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  static const _titles = ['API Explorer', 'Galeria de Cães'];

  final _screens = const [
    _KeepAliveWrapper(child: PostScreen()),
    _KeepAliveWrapper(child: DogGalleryScreen()),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_currentIndex])),
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) =>
            setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.article_outlined),
            selectedIcon: Icon(Icons.article),
            label: 'Post',
          ),
          NavigationDestination(
            icon: Icon(Icons.pets_outlined),
            selectedIcon: Icon(Icons.pets),
            label: 'Cães',
          ),
        ],
      ),
    );
  }
}

/// Mantém cada aba viva ao alternar entre elas, evitando que a
/// galeria refaça a requisição toda vez que o usuário sai da aba de
/// Post e volta pra aba de Cães (e vice-versa).
class _KeepAliveWrapper extends StatefulWidget {
  const _KeepAliveWrapper({required this.child});

  final Widget child;

  @override
  State<_KeepAliveWrapper> createState() => _KeepAliveWrapperState();
}

class _KeepAliveWrapperState extends State<_KeepAliveWrapper>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
