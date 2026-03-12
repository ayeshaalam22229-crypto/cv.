import 'package:flutter/material.dart';void main() {
  runApp(const CVApp());
}

class CVApp extends StatelessWidget {
  const CVApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ProCV Suite',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF002B49),
          brightness: Brightness.light,
        ),
        textTheme: const TextTheme(
          displaySmall: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF002B49), letterSpacing: 1.2),
          titleMedium: TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
        ),
      ),
      home: const AuthWrapper(),
    );
  }
}

// --- Auth Wrapper & Screens ---

class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> {
  bool isLoggedIn = false;

  void _login() => setState(() => isLoggedIn = true);
  void _logout() => setState(() => isLoggedIn = false);

  @override
  Widget build(BuildContext context) {
    return isLoggedIn ? MainNavigation(onLogout: _logout) : LoginScreen(onLogin: _login);
  }
}

class LoginScreen extends StatelessWidget {
  final VoidCallback onLogin;
  const LoginScreen({super.key, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF002B49), Color(0xFF004B7A)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.account_circle, size: 80, color: Color(0xFF002B49)),
                    const SizedBox(height: 16),
                    const Text('Welcome to ProCV', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Manage your professional & personal brand', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 32),
                    const TextField(decoration: InputDecoration(labelText: 'Email Address', border: OutlineInputBorder())),
                    const SizedBox(height: 16),
                    const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
                    const SizedBox(height: 32),
                    ElevatedButton(
                      onPressed: onLogin,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(55),
                        backgroundColor: const Color(0xFF002B49),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Login / Sign Up', style: TextStyle(fontSize: 18)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --- Data Models ---

class Experience {
  String title;
  String subtitle;
  String period;
  String description;

  Experience({required this.title, required this.subtitle, required this.period, this.description = ''});
  Experience.empty() : title = '', subtitle = '', period = '', description = '';
}

class Reference {
  String name;
  String role;
  String phone;
  String email;

  Reference({required this.name, required this.role, required this.phone, required this.email});
  Reference.empty() : name = '', role = '', phone = '', email = '';
}

class Hobby {
  String title;
  String description;
  IconData icon;
  Color color;
  List<String> linkedSkills;

  Hobby({required this.title, required this.description, required this.icon, required this.color, this.linkedSkills = const []});
  Hobby.empty() : title = '', description = '', icon = Icons.favorite, color = Colors.blue, linkedSkills = [];
}

class Achievement {
  String title;
  String year;
  String description;

  Achievement({required this.title, required this.year, required this.description});
  Achievement.empty() : title = '', year = '', description = '';
}

class CVData {
  String name;
  String professionalTitle;
  String hobbyTitle;
  String email;
  String phone;
  String location;
  String introduction;
  String profileImageUrl;
  List<String> skills;
  List<Experience> workExperience;
  List<Experience> education;
  List<Reference> references;
  List<Hobby> hobbies;
  List<Achievement> achievements;
  DateTime timestamp;

  CVData({
    this.name = 'RICHARD SWART',
    this.professionalTitle = 'MARKETING MANAGER',
    this.hobbyTitle = 'Adventure Enthusiast',
    this.email = 'hello@reallygreatsite.com',
    this.phone = '+123-456-7890',
    this.location = 'Any City, World',
    this.introduction = 'Passionate about bridging the gap between creativity and technical execution through innovative hobby-driven experiences.',
    this.profileImageUrl = 'assets/profile.jpg',
    this.skills = const ['Project Management', 'Branding', 'Leadership'],
    this.workExperience = const [],
    this.education = const [],
    this.references = const [],
    this.hobbies = const [],
    this.achievements = const [],
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  CVData copy() {
    return CVData(
      name: name,
      professionalTitle: professionalTitle,
      hobbyTitle: hobbyTitle,
      email: email,
      phone: phone,
      location: location,
      introduction: introduction,
      profileImageUrl: profileImageUrl,
      skills: List.from(skills),
      workExperience: workExperience.map((e) => Experience(title: e.title, subtitle: e.subtitle, period: e.period, description: e.description)).toList(),
      education: education.map((e) => Experience(title: e.title, subtitle: e.subtitle, period: e.period, description: e.description)).toList(),
      references: references.map((e) => Reference(name: e.name, role: e.role, phone: e.phone, email: e.email)).toList(),
      hobbies: hobbies.map((h) => Hobby(title: h.title, description: h.description, icon: h.icon, color: h.color, linkedSkills: List.from(h.linkedSkills))).toList(),
      achievements: achievements.map((a) => Achievement(title: a.title, year: a.year, description: a.description)).toList(),
      timestamp: timestamp,
    );
  }
}

// --- Helper for Images ---
ImageProvider getProfileImage(String path) {
  if (path.startsWith('http')) return NetworkImage(path);
  return AssetImage(path);
}

// --- Main Navigation ---

class MainNavigation extends StatefulWidget {
  final VoidCallback onLogout;
  const MainNavigation({super.key, required this.onLogout});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;
  late CVData _cvData;
  final List<CVData> _history = [];

  @override
  void initState() {
    super.initState();
    _cvData = CVData(
      workExperience: [
        Experience(title: 'Senior Developer', subtitle: 'Tech Solutions', period: '2020-2024', description: 'Led mobile team.'),
      ],
      education: [
        Experience(title: 'B.S. CS', subtitle: 'State University', period: '2016-2020'),
      ],
      hobbies: [
        Hobby(title: 'Photography', description: 'Nature and Street', icon: Icons.camera_alt, color: Colors.teal, linkedSkills: ['Editing']),
      ],
    );
  }

  void _updateData(CVData newData) {
    setState(() {
      _history.insert(0, _cvData.copy());
      _cvData = newData;
      _currentIndex = 0; // Go to Professional Preview
    });
  }

  void _restore(CVData old) {
    setState(() {
      _history.insert(0, _cvData.copy());
      _cvData = old.copy();
      _currentIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      ProfessionalPreview(data: _cvData),
      HobbyPreview(data: _cvData),
      BuilderForm(data: _cvData, onSave: _updateData),
      HistoryView(history: _history, onRestore: _restore),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_currentIndex == 1 ? 'Hobby-Based CV' : 'My Smart CV'),
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: widget.onLogout),
        ],
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.work), label: 'Professional'),
          NavigationDestination(icon: Icon(Icons.palette), label: 'Hobby'),
          NavigationDestination(icon: Icon(Icons.edit_note), label: 'Builder'),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
        ],
      ),
    );
  }
}

// --- VIEW: PROFESSIONAL PREVIEW ---
class ProfessionalPreview extends StatelessWidget {
  final CVData data;
  const ProfessionalPreview({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Sidebar
        Container(
          width: 140,
          color: const Color(0xFF002B49),
          child: Column(
            children: [
              const SizedBox(height: 40),
              CircleAvatar(radius: 45, backgroundImage: getProfileImage(data.profileImageUrl)),
              const SizedBox(height: 20),
              _sidebarSection('Contact'),
              _sidebarText(data.phone),
              _sidebarText(data.email),
              _sidebarText(data.location),
              const SizedBox(height: 20),
              _sidebarSection('Skills'),
              ...data.skills.map((s) => _sidebarText('• $s')),
            ],
          ),
        ),
        // Main Content
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF002B49))),
                Text(data.professionalTitle, style: const TextStyle(fontSize: 16, color: Colors.blueGrey)),
                const Divider(height: 32),
                _sectionHeader('Profile'),
                Text(data.introduction),
                const SizedBox(height: 24),
                _sectionHeader('Experience'),
                ...data.workExperience.map((e) => _itemBlock(e)),
                const SizedBox(height: 24),
                _sectionHeader('Education'),
                ...data.education.map((e) => _itemBlock(e)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _sidebarSection(String t) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(t.toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
  );

  Widget _sidebarText(String t) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    child: Text(t, style: const TextStyle(color: Colors.white70, fontSize: 10), textAlign: TextAlign.center),
  );

  Widget _sectionHeader(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(t.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF002B49))),
  );

  Widget _itemBlock(Experience e) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(e.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(e.period, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
        Text(e.subtitle, style: const TextStyle(fontStyle: FontStyle.italic)),
        if (e.description.isNotEmpty) Text(e.description, style: const TextStyle(fontSize: 13)),
      ],
    ),
  );
}

// --- VIEW: HOBBY PREVIEW ---
class HobbyPreview extends StatelessWidget {
  final CVData data;
  const HobbyPreview({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          CircleAvatar(radius: 60, backgroundImage: getProfileImage(data.profileImageUrl)),
          const SizedBox(height: 16),
          Text(data.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
          Text(data.hobbyTitle, style: const TextStyle(fontSize: 18, color: Colors.blue)),
          const SizedBox(height: 32),
          const Align(alignment: Alignment.centerLeft, child: Text('My Creative Hobbies', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          const Divider(),
          ...data.hobbies.map((h) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Icon(h.icon, color: h.color),
              title: Text(h.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(h.description),
            ),
          )),
        ],
      ),
    );
  }
}

// --- VIEW: BUILDER FORM ---
class BuilderForm extends StatefulWidget {
  final CVData data;
  final Function(CVData) onSave;
  const BuilderForm({super.key, required this.data, required this.onSave});

  @override
  State<BuilderForm> createState() => _BuilderFormState();
}

class _BuilderFormState extends State<BuilderForm> {
  final _formKey = GlobalKey<FormState>();
  late CVData _current;

  @override
  void initState() {
    super.initState();
    _current = widget.data.copy();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text('Main Info', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            TextFormField(initialValue: _current.name, decoration: const InputDecoration(labelText: 'Full Name'), onSaved: (v) => _current.name = v ?? ''),
            TextFormField(initialValue: _current.professionalTitle, decoration: const InputDecoration(labelText: 'Professional Title'), onSaved: (v) => _current.professionalTitle = v ?? ''),
            TextFormField(initialValue: _current.email, decoration: const InputDecoration(labelText: 'Email'), onSaved: (v) => _current.email = v ?? ''),
            TextFormField(initialValue: _current.phone, decoration: const InputDecoration(labelText: 'Phone'), onSaved: (v) => _current.phone = v ?? ''),
            TextFormField(initialValue: _current.location, decoration: const InputDecoration(labelText: 'Location'), onSaved: (v) => _current.location = v ?? ''),
            TextFormField(initialValue: _current.introduction, maxLines: 3, decoration: const InputDecoration(labelText: 'Introduction'), onSaved: (v) => _current.introduction = v ?? ''),
            TextFormField(initialValue: _current.skills.join(', '), decoration: const InputDecoration(labelText: 'Skills (Comma separated)'), onSaved: (v) => _current.skills = v?.split(',').map((e) => e.trim()).toList() ?? []),

            const SizedBox(height: 24),
            _listHeader('Experience', () => setState(() => _current.workExperience.add(Experience.empty()))),
            ..._current.workExperience.asMap().entries.map((e) => _itemEditor(e.value, () => setState(() => _current.workExperience.removeAt(e.key)))),

            _listHeader('Education', () => setState(() => _current.education.add(Experience.empty()))),
            ..._current.education.asMap().entries.map((e) => _itemEditor(e.value, () => setState(() => _current.education.removeAt(e.key)))),

            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                _formKey.currentState!.save();
                widget.onSave(_current);
              },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF002B49), foregroundColor: Colors.white, minimumSize: const Size.fromHeight(50)),
              child: const Text('Save Profile & Sync'),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _listHeader(String t, VoidCallback onAdd) => Row(
    children: [Text(t, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const Spacer(), IconButton(icon: const Icon(Icons.add_circle), onPressed: onAdd)],
  );

  Widget _itemEditor(Experience e, VoidCallback onDel) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          TextFormField(initialValue: e.title, decoration: const InputDecoration(labelText: 'Position/Degree'), onSaved: (v) => e.title = v ?? ''),
          TextFormField(initialValue: e.subtitle, decoration: const InputDecoration(labelText: 'Company/School'), onSaved: (v) => e.subtitle = v ?? ''),
          TextFormField(initialValue: e.period, decoration: const InputDecoration(labelText: 'Period'), onSaved: (v) => e.period = v ?? ''),
          TextButton(onPressed: onDel, child: const Text('Delete', style: TextStyle(color: Colors.red))),
        ],
      ),
    ),
  );
}

// --- VIEW: HISTORY ---
class HistoryView extends StatelessWidget {
  final List<CVData> history;
  final Function(CVData) onRestore;
  const HistoryView({super.key, required this.history, required this.onRestore});

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) return const Center(child: Text('No history yet.'));
    return ListView.builder(
      itemCount: history.length,
      itemBuilder: (ctx, i) => ListTile(
        title: Text(history[i].professionalTitle),
        subtitle: Text('Modified: ${history[i].timestamp.hour}:${history[i].timestamp.minute}'),
        trailing: ElevatedButton(onPressed: () => onRestore(history[i]), child: const Text('Restore')),
      ),
    );
  }
}