import 'package:flutter/material.dart';

void main() {
  runApp(const CourseDashboardApp());
}

class CourseDashboardApp extends StatelessWidget {
  const CourseDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const Dashboard(),
    );
  }
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});
  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _index = 0;
  String _selectedCategory = 'Science';
  double _scale = 1.0;

  final courses = const [
    {'name': 'Mobile App Dev', 'instructor': 'Dr. Mensah', 'icon': Icons.phone_iphone},
    {'name': 'Data Structures', 'instructor': 'Ms. Adjei', 'icon': Icons.storage},
    {'name': 'Operating Systems', 'instructor': 'Mr. Owusu', 'icon': Icons.memory},
    {'name': 'Databases', 'instructor': 'Dr. Boateng', 'icon': Icons.storage_outlined},
    {'name': 'Networks', 'instructor': 'Ms. Akua', 'icon': Icons.wifi},
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Show exit confirmation when user tries to leave using back button
        final shouldExit = await _showExitDialog(context);
        return shouldExit ?? false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Course Dashboard'),
          actions: [
            TextButton.icon(
              onPressed: () async {
                final exit = await _showExitDialog(context);
                if (exit == true) {
                  // In a production app, consider SystemNavigator.pop() or exit(0)
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Exiting... (simulate)')),
                    );
                  }
                }
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: TextButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: _buildBody(),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Courses'),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    switch (_index) {
      case 0:
        return _homeTab();
      case 1:
        return _coursesTab();
      case 2:
        return _profileTab();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _homeTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Active Tab: Home', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        AnimatedScale(
          scale: _scale,
          duration: const Duration(milliseconds: 250),
          child: FilledButton(
            onPressed: () {
              setState(() {
                _scale = _scale == 1.0 ? 1.2 : 1.0;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Enroll tapped!')),
              );
            },
            child: const Text('Enroll in a Course'),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Select Category:'),
        const SizedBox(height: 8),
        DropdownButton<String>(
          value: _selectedCategory,
          items: const [
            DropdownMenuItem(value: 'Science', child: Text('Science')),
            DropdownMenuItem(value: 'Arts', child: Text('Arts')),
            DropdownMenuItem(value: 'Technology', child: Text('Technology')),
          ],
          onChanged: (val) => setState(() => _selectedCategory = val ?? 'Science'),
        ),
        const SizedBox(height: 12),
        Text('Selected Category: $_selectedCategory'),
      ],
    );
  }

  Widget _coursesTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Active Tab: Courses', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.separated(
            itemCount: courses.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final c = courses[index];
              return ListTile(
                leading: Icon(c['icon'] as IconData),
                title: Text(c['name'] as String),
                subtitle: Text('Instructor: ${c['instructor']}'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _profileTab() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Active Tab: Profile', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        const CircleAvatar(
          radius: 36,
          child: Icon(Icons.person, size: 36),
        ),
        const SizedBox(height: 12),
        const Text('Student: ABDUL RAHAMAN (UEB3263322)'),
      ],
    );
  }

  Future<bool?> _showExitDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Exit'),
        content: const Text('Are you sure you want to exit the app?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('No'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Yes'),
          ),
        ],
      ),
    );
  }
}