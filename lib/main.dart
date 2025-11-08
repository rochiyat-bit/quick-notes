import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';

/// Main entry point of the application
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await initializeHive();

  // Set preferred orientations
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(
    const ProviderScope(
      child: QuickNoteApp(),
    ),
  );
}

/// Initialize Hive database
Future<void> initializeHive() async {
  try {
    // Get application documents directory
    final appDocumentDir = await getApplicationDocumentsDirectory();

    // Initialize Hive
    await Hive.initFlutter(appDocumentDir.path);

    // Register Hive adapters
    // Note: Generated adapters will be registered here after running build_runner
    // Hive.registerAdapter(NoteModelAdapter());
    // Hive.registerAdapter(CategoryModelAdapter());
    // Hive.registerAdapter(UserModelAdapter());
    // Hive.registerAdapter(SettingsModelAdapter());
    // Hive.registerAdapter(SyncStatusModelAdapter());
    // Hive.registerAdapter(SyncQueueModelAdapter());

    // Open Hive boxes
    await Future.wait([
      Hive.openBox(AppConstants.hiveBoxNotes),
      Hive.openBox(AppConstants.hiveBoxCategories),
      Hive.openBox(AppConstants.hiveBoxSettings),
      Hive.openBox(AppConstants.hiveBoxUser),
      Hive.openBox(AppConstants.hiveBoxSyncQueue),
      Hive.openBox(AppConstants.hiveBoxSyncStatus),
    ]);

    debugPrint('✅ Hive initialized successfully');
  } catch (e) {
    debugPrint('❌ Error initializing Hive: $e');
    rethrow;
  }
}

/// Root application widget
class QuickNoteApp extends ConsumerWidget {
  const QuickNoteApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch theme mode from settings
    // final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,

      // Theme configuration
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Will be dynamic based on settings

      // Home screen
      home: const AppScaffold(),

      // Error handling
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(1.0), // Prevent font scaling issues
          ),
          child: child!,
        );
      },
    );
  }
}

/// Main application scaffold
class AppScaffold extends StatefulWidget {
  const AppScaffold({super.key});

  @override
  State<AppScaffold> createState() => _AppScaffoldState();
}

class _AppScaffoldState extends State<AppScaffold> {
  int _currentIndex = 0;

  // Navigation pages
  final List<Widget> _pages = const [
    HomePage(),
    SearchPage(),
    ProfilePage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.note),
            label: 'Notes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

/// Home page (Notes list)
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick Notes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync),
            onPressed: () {
              // Trigger manual sync
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sync triggered')),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.note_add,
              size: 100,
              color: Colors.grey,
            ),
            const SizedBox(height: 24),
            Text(
              'No notes yet',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the + button to create your first note',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to add note screen
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Add note screen')),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// Search page
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search notes...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: Text(
                  'Search for notes by title, content, or tags',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Profile page (Google Sign In)
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                // Trigger Google Sign In
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Sign in with Google')),
                );
              },
              icon: const Icon(Icons.login),
              label: const Text('Sign in with Google'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Settings page
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          const ListTile(
            title: Text('Sync Settings'),
            subtitle: Text('Configure auto-sync and Google Drive'),
            leading: Icon(Icons.sync),
          ),
          SwitchListTile(
            title: const Text('Auto Sync'),
            subtitle: const Text('Automatically sync notes with Google Drive'),
            value: false,
            onChanged: (value) {},
            secondary: const Icon(Icons.cloud_sync),
          ),
          SwitchListTile(
            title: const Text('Sync only on WiFi'),
            subtitle: const Text('Sync only when connected to WiFi'),
            value: true,
            onChanged: (value) {},
            secondary: const Icon(Icons.wifi),
          ),
          const Divider(),
          const ListTile(
            title: Text('Theme'),
            subtitle: Text('Choose app theme'),
            leading: Icon(Icons.palette),
          ),
          const ListTile(
            title: Text('Voice Settings'),
            subtitle: Text('Configure voice input language'),
            leading: Icon(Icons.mic),
          ),
          const Divider(),
          ListTile(
            title: const Text('About'),
            subtitle: Text('Version ${AppConstants.appVersion}'),
            leading: const Icon(Icons.info),
          ),
        ],
      ),
    );
  }
}
