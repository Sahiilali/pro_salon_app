import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() => runApp(const MaterialApp(home: SplashScreen(), debugShowCheckedModeBanner: false));

// --- GLOBAL DATA ---
class AppData {
  static List<Map<String, dynamic>> allBookings = [];
  static Map<String, int> slotTracker = {};
  static Map<String, String> registeredUsers = {}; 

  static Map<String, List<Map<String, dynamic>>> services = {
    "Haircut": [
      {"name": "Buzz Cut", "price": 200, "icon": Icons.content_cut},
      {"name": "Fade Cut", "price": 300, "icon": Icons.content_cut},
      {"name": "Long Layer", "price": 400, "icon": Icons.face_retouching_natural},
      {"name": "Classic Cut", "price": 250, "icon": Icons.content_cut},
      {"name": "Kids Cut", "price": 150, "icon": Icons.child_care},
    ],
    "Massage": [
      {"name": "Full Body", "price": 800, "icon": Icons.accessibility},
      {"name": "Head Massage", "price": 200, "icon": Icons.spa},
      {"name": "Foot Massage", "price": 300, "icon": Icons.do_not_step},
      {"name": "Deep Tissue", "price": 1200, "icon": Icons.hot_tub},
      {"name": "Back Massage", "price": 500, "icon": Icons.spa},
    ],
    "Facial": [
      {"name": "Gold Facial", "price": 1500, "icon": Icons.face},
      {"name": "Fruit Facial", "price": 600, "icon": Icons.face_retouching_natural},
      {"name": "Detan Pack", "price": 400, "icon": Icons.clean_hands},
      {"name": "Anti-Aging", "price": 2000, "icon": Icons.face},
      {"name": "Charcoal Mask", "price": 500, "icon": Icons.face},
    ],
    "Spa": [
      {"name": "Steam Bath", "price": 400, "icon": Icons.hot_tub},
      {"name": "Body Scrub", "price": 700, "icon": Icons.brush},
      {"name": "Aromatherapy", "price": 1500, "icon": Icons.local_florist},
      {"name": "Mud Wrap", "price": 1000, "icon": Icons.layers},
      {"name": "Pedicure", "price": 600, "icon": Icons.back_hand},
    ],
    "Keratin": [
      {"name": "Keratin Treat", "price": 3000, "icon": Icons.waves},
      {"name": "Smoothing", "price": 2500, "icon": Icons.auto_awesome},
      {"name": "Hair Protein", "price": 2000, "icon": Icons.health_and_safety},
      {"name": "Color Protect", "price": 1500, "icon": Icons.color_lens},
      {"name": "Scalp Therapy", "price": 1000, "icon": Icons.medical_services},
    ],
  };
}

// --- 1. SPLASH SCREEN ---
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => const RoleSelectionPage()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Icon(Icons.face_retouching_natural, size: 100, color: Color(0xFF006064))));
  }
}

// --- 2. ROLE SELECTION ---
class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(padding: const EdgeInsets.all(20), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.face_retouching_natural, size: 80, color: Color(0xFF006064)),
        const SizedBox(height: 20),
        const Text("Welcome To Pro Salon", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 40),
        _btn(context, "Admin Panel", Icons.admin_panel_settings, "Admin"),
        const SizedBox(height: 20),
        _btn(context, "Customer / User", Icons.person, "User"),
      ])),
    );
  }
  Widget _btn(c, t, i, r) => ElevatedButton(
    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF006064), minimumSize: const Size(double.infinity, 60), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
    onPressed: () => Navigator.push(c, MaterialPageRoute(builder: (ctx) => LoginPage(role: r))),
    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(i, color: Colors.white), const SizedBox(width: 15), Text(t, style: const TextStyle(color: Colors.white, fontSize: 18))]),
  );
}

// --- 3. LOGIN & SIGNUP (With Confirm Password) ---
class LoginPage extends StatefulWidget {
  final String role;
  const LoginPage({super.key, required this.role});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isSignUp = false;
  final _u = TextEditingController();
  final _p = TextEditingController();
  final _cp = TextEditingController();

  void _submit() {
    String user = _u.text.trim().toLowerCase();
    String pass = _p.text.trim();
    if (isSignUp) {
      if (pass != _cp.text.trim()) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Password mismatch!")));
        return;
      }
      AppData.registeredUsers[user] = pass;
      setState(() => isSignUp = false);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Registered! Login Now."), backgroundColor: Colors.green));
    } else {
      if (AppData.registeredUsers[user] == pass || (user == "admin" && pass == "admin123")) {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (c) => widget.role == "Admin" ? const AdminDashboard() : UserDashboard(userName: user)));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Failed! Check username/password."), backgroundColor: Colors.red));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("${widget.role} Access"), backgroundColor: const Color(0xFF006064)),
      body: SingleChildScrollView(padding: const EdgeInsets.all(25), child: Column(children: [
        const Icon(Icons.face_retouching_natural, size: 80, color: Color(0xFF006064)),
        const SizedBox(height: 30),
        TextField(controller: _u, decoration: const InputDecoration(labelText: 'Username', border: OutlineInputBorder())),
        const SizedBox(height: 15),
        TextField(controller: _p, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
        if (isSignUp) ...[
          const SizedBox(height: 15),
          TextField(controller: _cp, obscureText: true, decoration: const InputDecoration(labelText: 'Confirm Password', border: OutlineInputBorder())),
        ],
        const SizedBox(height: 30),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF006064), minimumSize: const Size(double.infinity, 50)),
          onPressed: _submit, child: Text(isSignUp ? "REGISTER" : "LOGIN", style: const TextStyle(color: Colors.white)),
        ),
        TextButton(onPressed: () => setState(() => isSignUp = !isSignUp), child: Text(isSignUp ? "Back to Login" : "New? Create Account")),
      ])),
    );
  }
}

// --- 4. CUSTOMER DASHBOARD ---
class UserDashboard extends StatefulWidget {
  final String userName;
  const UserDashboard({super.key, required this.userName});
  @override
  State<UserDashboard> createState() => _UserDashboardState();
}

class _UserDashboardState extends State<UserDashboard> {
  String? selCat; Map<String, dynamic>? selSub; DateTime selDate = DateTime.now(); TimeOfDay selTime = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Salon Booking"), backgroundColor: const Color(0xFF006064)),
      body: SingleChildScrollView(padding: const EdgeInsets.all(15), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text("Hello, ${widget.userName}!", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 20),
        GridView.count(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10,
          children: AppData.services.keys.map((c) => GestureDetector(
            onTap: () => setState(() { selCat = c; selSub = null; }),
            child: Container(
              decoration: BoxDecoration(color: selCat == c ? const Color(0xFF006064) : Colors.teal.shade50, borderRadius: BorderRadius.circular(15)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(_getIcon(c), color: selCat == c ? Colors.white : Colors.black),
                Text(c, style: TextStyle(color: selCat == c ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
              ]),
            ),
          )).toList(),
        ),
        if (selCat != null) ...[
          const SizedBox(height: 25),
          Text("Choose $selCat Type", style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          ...AppData.services[selCat]!.map((s) => Card(child: RadioListTile(
            secondary: Icon(s['icon'] as IconData, color: const Color(0xFF006064)),
            title: Text("${s['name']} (₹${s['price']})"), value: s, groupValue: selSub, onChanged: (v) => setState(() => selSub = v as Map<String, dynamic>)))),
        ],
        const SizedBox(height: 25),
        Row(children: [
          Expanded(child: ListTile(title: Text(DateFormat('yyyy-MM-dd').format(selDate)), leading: const Icon(Icons.calendar_today), onTap: () async {
            DateTime? p = await showDatePicker(context: context, initialDate: selDate, firstDate: DateTime.now(), lastDate: DateTime(2027));
            if (p != null) setState(() => selDate = p);
          })),
          Expanded(child: ListTile(title: Text(selTime.format(context)), leading: const Icon(Icons.access_time), onTap: () async {
            TimeOfDay? t = await showTimePicker(context: context, initialTime: selTime);
            if (t != null) setState(() => selTime = t);
          })),
        ]),
        const SizedBox(height: 30),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF006064), minimumSize: const Size(double.infinity, 55), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
          onPressed: _book, child: const Text("BOOK NOW", style: TextStyle(color: Colors.white, fontSize: 18))),
      ])),
    );
  }

  void _book() {
    if (selSub == null) return;
    DateTime picked = DateTime(selDate.year, selDate.month, selDate.day, selTime.hour, selTime.minute);
    if (picked.isBefore(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("ERROR: SELECT THE PROPER TIME!!!")));
      return;
    }
    String key = "${DateFormat('yyyy-MM-dd').format(selDate)}_${selTime.format(context)}";
    if ((AppData.slotTracker[key] ?? 0) >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("SLOT FULL!!! .PLEASE TRY AFTER 1 HOUR")));
    } else {
      setState(() {
        AppData.slotTracker[key] = (AppData.slotTracker[key] ?? 0) + 1;
        AppData.allBookings.add({'user': widget.userName, 'service': selSub!['name'], 'price': selSub!['price'], 'date': DateFormat('yyyy-MM-dd').format(selDate), 'time': selTime.format(context), 'status': 'Pending'});
      });
      _successDialog();
    }
  }

  void _successDialog() {
    showDialog(context: context, builder: (c) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.check_circle, color: Colors.green, size: 80),
        const SizedBox(height: 15),
        const Text("Confirmed!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        Text("Booking for ${selSub!['name']} is successful!"),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: () => Navigator.pop(c), child: const Text("OK"))
      ]),
    ));
  }

  IconData _getIcon(String c) {
    if (c == "Haircut") return Icons.content_cut;
    if (c == "Facial") return Icons.face;
    if (c == "Massage") return Icons.spa;
    if (c == "Spa") return Icons.hot_tub;
    return Icons.waves;
  }
}

// --- 5. ADMIN DASHBOARD ---
class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});
  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  @override
  Widget build(BuildContext context) {
    int rev = AppData.allBookings.fold(0, (sum, item) => sum + (item['price'] as int));
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Panel"), backgroundColor: const Color(0xFF006064)),
      body: Column(children: [
        Container(padding: const EdgeInsets.all(20), color: Colors.teal.shade50, child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
          _stat("Revenue", "₹$rev"), _stat("Bookings", "${AppData.allBookings.length}")
        ])),
        Expanded(child: ListView.builder(itemCount: AppData.allBookings.length, itemBuilder: (c, i) {
          var b = AppData.allBookings[i];
          return Card(child: ListTile(
            onTap: () => _showMenu(i),
            leading: CircleAvatar(backgroundColor: b['status'] == 'Pending' ? Colors.orange : Colors.green, child: Icon(b['status'] == 'Pending' ? Icons.timer : Icons.check, color: Colors.white)),
            title: Text("${b['user']} - ${b['service']}"),
            subtitle: Text("${b['date']} | ${b['time']}\nStatus: ${b['status']}"),
            trailing: Text("₹${b['price']}"),
          ));
        }))
      ]),
    );
  }
  void _showMenu(int i) {
    showModalBottomSheet(context: context, builder: (c) => Column(mainAxisSize: MainAxisSize.min, children: [
      ListTile(leading: const Icon(Icons.check, color: Colors.green), title: const Text("Completed"), onTap: () { setState(() => AppData.allBookings[i]['status'] = 'Completed'); Navigator.pop(c); }),
      ListTile(leading: const Icon(Icons.cancel, color: Colors.red), title: const Text("Delete"), onTap: () { setState(() => AppData.allBookings.removeAt(i)); Navigator.pop(c); }),
    ]));
  }
  Widget _stat(l, v) => Column(children: [Text(l), Text(v, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))]);
}