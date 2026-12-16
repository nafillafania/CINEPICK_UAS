import 'package:flutter/material.dart';

import 'pages/actors_page.dart';
import 'pages/favorites_page.dart';
import 'pages/home_page.dart';
import 'pages/search_page.dart';
import 'pages/top_rated_page.dart';
import 'pages/watchlist_page.dart';
import 'services/favorites_store.dart';
import 'services/watchlist_store.dart';

const Color cineBackground = Color(0xFF0B0D17);
const Color cinePurple = Color(0xFF8957F5);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CinePickApp());
}

class CinePickApp extends StatefulWidget {
  const CinePickApp({super.key});

  @override
  State<CinePickApp> createState() => _CinePickAppState();
}

class _CinePickAppState extends State<CinePickApp> {
  final FavoritesStore _favorites = FavoritesStore();
  final WatchlistStore _watchlist = WatchlistStore();

  @override
  void initState() {
    super.initState();
    _favorites.load();
    _watchlist.load();
  }

  @override
  void dispose() {
    _favorites.dispose();
    _watchlist.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'CinePick',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          brightness: Brightness.dark,
          scaffoldBackgroundColor: cineBackground,
          colorScheme: ColorScheme.fromSeed(
            seedColor: cinePurple,
            brightness: Brightness.dark,
          ),
          appBarTheme: const AppBarTheme(
            backgroundColor: cineBackground,
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: false,
          ),
          navigationBarTheme: NavigationBarThemeData(
            backgroundColor: const Color(0xFF201D2B),
            indicatorColor: cinePurple.withValues(alpha: 0.22),
            labelTextStyle: WidgetStateProperty.all(
              const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ),
        home: MainNavigation(
          favorites: _favorites,
          watchlist: _watchlist,
        ),
      );
}

class MainNavigation extends StatefulWidget {
  final FavoritesStore favorites;
  final WatchlistStore watchlist;

  const MainNavigation({
    super.key,
    required this.favorites,
    required this.watchlist,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        key: const PageStorageKey('home'),
        favorites: widget.favorites,
        watchlist: widget.watchlist,
        onExplore: () => setState(() => _selectedIndex = 1),
      ),
      SearchPage(
        key: const PageStorageKey('search'),
        favorites: widget.favorites,
        watchlist: widget.watchlist,
      ),
      FavoritesPage(
        key: const PageStorageKey('favorites'),
        favorites: widget.favorites,
        watchlist: widget.watchlist,
      ),
      TopRatedPage(
        key: const PageStorageKey('top-rated'),
        favorites: widget.favorites,
        watchlist: widget.watchlist,
      ),
      WatchlistPage(
        key: const PageStorageKey('watchlist'),
        favorites: widget.favorites,
        watchlist: widget.watchlist,
      ),
      const ActorsPage(
        key: PageStorageKey('actors'),
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_rounded),
            label: 'Cari',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border_rounded),
            selectedIcon: Icon(Icons.favorite_rounded),
            label: 'Favorit',
          ),
          NavigationDestination(
            icon: Icon(Icons.leaderboard_outlined),
            selectedIcon: Icon(Icons.leaderboard_rounded),
            label: 'Rating',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border_rounded),
            selectedIcon: Icon(Icons.bookmark_rounded),
            label: 'Tontonan',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            selectedIcon: Icon(Icons.people_rounded),
            label: 'Aktor',
          ),
        ],
      ),
    );
  }
}
