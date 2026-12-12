
import 'package:flutter/material.dart';

void main() {
  runApp(const MySpaceApp());
}

class MySpaceApp extends StatelessWidget {
  const MySpaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MySpace',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6558D3),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<String> tasks = [
    'Complete Mathematics homework',
    'Revise Physics formulas',
    'Read Chemistry notes',
  ];

  final List<bool> completed = [false, false, false];

  final List<String> notes = [
    'Remember to revise important formulas.',
    'Prepare questions for the next study session.',
  ];

  final List<String> pages = [
    'Dashboard',
    'My Tasks',
    'Timetable',
    'My Notes',
    'AI Assistant',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'MySpace',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(12),
            child: CircleAvatar(
              child: Icon(Icons.person),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            dashboard(),
            taskPage(),
            timetablePage(),
            notesPage(),
            aiPage(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.check_circle_outline),
            label: 'Tasks',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month),
            label: 'Plan',
          ),
          NavigationDestination(
            icon: Icon(Icons.note_alt_outlined),
            label: 'Notes',
          ),
          NavigationDestination(
            icon: Icon(Icons.smart_toy_outlined),
            label: 'AI',
          ),
        ],
      ),
    );
  }

  Widget heading(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 25, fontWeight: FontWeight.bold)),
        const SizedBox(height: 6),
        Text(subtitle,
            style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget dashboard() {
    int done = completed.where((x) => x).length;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        heading('Hello, Student 👋', 'Welcome to your study space'),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF6558D3), Color(0xFF9688F5)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('YOUR DAILY GOAL',
                  style: TextStyle(color: Colors.white70)),
              SizedBox(height: 10),
              Text('Make today count!',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.bold)),
              Text('Small steps lead to big achievements.',
                  style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: statCard('Total Tasks', '${tasks.length}',
                  Icons.assignment_outlined),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: statCard('Completed', '$done',
                  Icons.task_alt),
            ),
          ],
        ),
        const SizedBox(height: 25),
        const Text('Quick Access',
            style: TextStyle(
                fontSize: 19, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        ...List.generate(pages.length - 1, (i) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.arrow_forward_ios),
              title: Text(pages[i + 1]),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => setState(() => selectedIndex = i + 1),
            ),
          );
        }),
      ],
    );
  }

  Widget statCard(String title, String value, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: const Color(0xFF6558D3)),
            const SizedBox(height: 12),
            Text(value,
                style: const TextStyle(
                    fontSize: 25, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget taskPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        heading('My Tasks', 'Stay organised and focused'),
        const SizedBox(height: 20),
        ...List.generate(tasks.length, (i) {
          return Card(
            child: CheckboxListTile(
              value: completed[i],
              title: Text(tasks[i]),
              onChanged: (value) {
                setState(() => completed[i] = value ?? false);
              },
            ),
          );
        }),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: addTask,
          icon: const Icon(Icons.add),
          label: const Text('Add New Task'),
        ),
      ],
    );
  }

  void addTask() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New Task'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter your task',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  tasks.add(controller.text.trim());
                  completed.add(false);
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Widget timetablePage() {
    final subjects = [
      ['08:00 AM', 'Mathematics'],
      ['10:00 AM', 'Physics'],
      ['12:00 PM', 'Chemistry'],
      ['04:00 PM', 'Revision'],
    ];

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        heading('Smart Timetable', 'Plan your study sessions'),
        const SizedBox(height: 20),
        ...subjects.map((item) => Card(
              child: ListTile(
                leading: const Icon(Icons.access_time,
                    color: Color(0xFF6558D3)),
                title: Text(item[1]),
                subtitle: Text(item[0]),
              ),
            )),
      ],
    );
  }

  Widget notesPage() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        heading('My Notes', 'Your ideas in one place'),
        const SizedBox(height: 20),
        ...notes.map((note) => Card(
              child: ListTile(
                leading: const Icon(Icons.sticky_note_2_outlined),
                title: Text(note),
              ),
            )),
        FilledButton.icon(
          onPressed: () {
            final controller = TextEditingController();
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Create Note'),
                content: TextField(
                  controller: controller,
                  maxLines: 3,
                  decoration: const InputDecoration(
                      hintText: 'Write your note'),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  FilledButton(
                    onPressed: () {
                      if (controller.text.trim().isNotEmpty) {
                        setState(() => notes.add(controller.text.trim()));
                      }
                      Navigator.pop(context);
                    },
                    child: const Text('Save'),
                  ),
                ],
              ),
            );
          },
          icon: const Icon(Icons.add),
          label: const Text('Add Note'),
        ),
      ],
    );
  }

  Widget aiPage() {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          heading('AI Study Assistant', 'Your learning companion'),
          const SizedBox(height: 25),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.smart_toy,
                      size: 55, color: Color(0xFF6558D3)),
                  SizedBox(height: 12),
                  Text('Study smarter with AI',
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text(
                    'AI integration is coming soon. '
                    'A secure backend connection is needed '
                    'to provide real AI answers.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
