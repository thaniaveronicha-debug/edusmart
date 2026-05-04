import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'e-RPH System',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue.shade900),
      ),
      home: const ResponsiveWrapper(child: ERPHHomePage()),
    );
  }
}

// Wrapper untuk memastikan paparan Web sentiasa kemas di tengah
class ResponsiveWrapper extends StatelessWidget {
  final Widget child;
  const ResponsiveWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 800), // Had lebar untuk Web
        child: Container(
          decoration: BoxDecoration(
            boxShadow: [
              if (MediaQuery.of(context).size.width > 800)
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 5),
                )
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class ERPHHomePage extends StatelessWidget {
  const ERPHHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isWeb = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(isWeb),
            
            const SizedBox(height: 20),

            // Profile Section
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              child: CircleAvatar(
                radius: 47,
                backgroundImage: NetworkImage('https://via.placeholder.com/150'), 
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'CIKGU ZAKARIA BIN MOHAMED',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const Text(
              'Guru Akademik Biasa | SK Telok Kalong',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            
            const Divider(indent: 60, endIndent: 60, thickness: 1, height: 40),

            // Grid Menu Section (Responsif)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: isWeb ? 6 : 4, // 6 kolum untuk Web, 4 untuk Mobile
                mainAxisSpacing: 20,
                crossAxisSpacing: 15,
                childAspectRatio: 0.8, 
                children: [
                  _buildMenuItem(context, Icons.assignment, 'eRPH', Colors.blue),
                  _buildMenuItem(context, Icons.folder_shared, 'Fail KSSR\nDSKP', Colors.blue),
                  _buildMenuItem(context, Icons.menu_book, 'Buku Teks\nDigital', Colors.blue),
                  _buildMenuItem(context, Icons.video_library, 'BBM /\nABBM', Colors.blue),
                  
                  _buildMenuItem(context, Icons.fact_check, 'PBD &\nPentaksiran', Colors.orange),
                  _buildMenuItem(context, Icons.groups, 'Profil\nMurid', Colors.orange),
                  _buildMenuItem(context, Icons.bar_chart, 'Analisis\nIntervensi', Colors.orange),
                  _buildMenuItem(context, Icons.lightbulb, 'Idea PdPc\nInovasi', Colors.orange),

                  _buildMenuItem(context, Icons.description, 'Dokumen\nAdmin', Colors.teal),
                  _buildMenuItem(context, Icons.event_note, 'To-Do &\nPlanner', Colors.teal, onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const ResponsiveWrapper(child: ToDoPlannerScreen())));
                  }),
                  _buildMenuItem(context, Icons.sports_soccer, 'Rekod\nKoko', Colors.teal),
                  _buildMenuItem(context, Icons.cloud_circle, 'Sumber\nOnline', Colors.teal),
                ],
              ),
            ),

            // Banner Section
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(colors: [Colors.blue.shade900, Colors.blue.shade500]),
              ),
              child: const Column(
                children: [
                  Icon(Icons.auto_awesome, color: Colors.white, size: 30),
                  SizedBox(height: 10),
                  Text(
                    '"Pendidikan Berkualiti, Insan Terdidik, Negara Sejahtera"',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 100), 
          ],
        ),
      ),
      
      bottomNavigationBar: _buildBottomNav(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: const CircleBorder(),
        backgroundColor: Colors.blue.shade900,
        child: const Icon(Icons.qr_code_scanner, color: Colors.white, size: 30),
      ),
    );
  }

  Widget _buildHeader(bool isWeb) {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.blue.shade900, Colors.blue.shade700],
        ),
        borderRadius: isWeb ? const BorderRadius.vertical(bottom: Radius.circular(30)) : null,
      ),
      child: const Center(
        child: Padding(
          padding: EdgeInsets.only(top: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'E-RPH SYSTEM',
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 2),
              ),
              Text(
                'PORTAL PENGURUSAN GURU BEREPUTASI',
                style: TextStyle(color: Colors.white70, fontSize: 10, letterSpacing: 1),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String label, Color color, {VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap ?? () {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Menu $label masih dalam pembangunan')));
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, height: 1.2),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomAppBar(
      height: 70,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'UTAMA', true),
          _buildNavItem(Icons.mail, 'MESEJ', false),
          const SizedBox(width: 40), 
          _buildNavItem(Icons.calendar_month, 'TAKWIM', false),
          _buildNavItem(Icons.person, 'PROFIL', false),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? Colors.blue.shade900 : Colors.grey, size: 24),
        Text(label, style: TextStyle(fontSize: 10, color: isActive ? Colors.blue.shade900 : Colors.grey)),
      ],
    );
  }
}

// Model & Screen To-Do
class TodoItem {
  String id;
  String title;
  String description;
  DateTime date;
  String time;

  TodoItem({required this.id, required this.title, required this.description, required this.date, required this.time});

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'date': Timestamp.fromDate(date),
      'time': time,
    };
  }

  factory TodoItem.fromFirestore(DocumentSnapshot doc) {
    Map data = doc.data() as Map<String, dynamic>;
    return TodoItem(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      date: (data['date'] as Timestamp).toDate(),
      time: data['time'] ?? '',
    );
  }
}

class ToDoPlannerScreen extends StatelessWidget {
  const ToDoPlannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('To-Do & Planner'),
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('todos').orderBy('date').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) return Center(child: Text('Ralat: ${snapshot.error}'));
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());

          final docs = snapshot.data!.docs;
          if (docs.isEmpty) return const Center(child: Text('Belum ada tugasan.'));

          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final item = TodoItem.fromFirestore(docs[index]);
              return Card(
                margin: const EdgeInsets.only(bottom: 15),
                child: ListTile(
                  leading: const Icon(Icons.check_circle_outline, color: Colors.teal),
                  title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${DateFormat('dd/MM/yyyy').format(item.date)} - ${item.time}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => FirebaseFirestore.instance.collection('todos').doc(item.id).delete(),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await showModalBottomSheet<Map<String, dynamic>>(
            context: context,
            builder: (context) => const AddTodoBottomSheet(),
          );
          if (result != null) {
            FirebaseFirestore.instance.collection('todos').add(result);
          }
        },
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class AddTodoBottomSheet extends StatefulWidget {
  const AddTodoBottomSheet({super.key});

  @override
  State<AddTodoBottomSheet> createState() => _AddTodoBottomSheetState();
}

class _AddTodoBottomSheetState extends State<AddTodoBottomSheet> {
  final _titleController = TextEditingController();
  DateTime _date = DateTime.now();
  TimeOfDay _time = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 20, right: 20, top: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Tambah Tugas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          TextField(controller: _titleController, decoration: const InputDecoration(labelText: 'Tajuk')),
          ListTile(
            title: Text('Tarikh: ${DateFormat('dd/MM/yyyy').format(_date)}'),
            trailing: const Icon(Icons.calendar_today),
            onTap: () async {
              final d = await showDatePicker(context: context, initialDate: _date, firstDate: DateTime.now(), lastDate: DateTime(2100));
              if (d != null) setState(() => _date = d);
            },
          ),
          ListTile(
            title: Text('Masa: ${_time.format(context)}'),
            trailing: const Icon(Icons.access_time),
            onTap: () async {
              final t = await showTimePicker(context: context, initialTime: _time);
              if (t != null) setState(() => _time = t);
            },
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, {
              'title': _titleController.text,
              'description': '',
              'date': Timestamp.fromDate(_date),
              'time': _time.format(context),
            }),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
            child: const Text('Simpan'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
