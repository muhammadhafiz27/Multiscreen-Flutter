import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login dan Navigasi Data',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LoginPage(),
    );
  }
}

// ----------------- Halaman Login (Menginput dan Mengirim Data) -----------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // Controller untuk mengambil teks dari TextField
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Kunci (Key) untuk form validation
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // Pastikan controller dibuang (dispose) untuk menghindari kebocoran memori
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    // Memeriksa validasi form
    if (_formKey.currentState!.validate()) {
      // Ambil nilai dari TextField
      String username = _usernameController.text;
      String password = _passwordController.text;

      // Pindah ke Halaman Utama dan Kirim Data
      Navigator.push(
        context,
        MaterialPageRoute(
          // Data username dan password dikirim melalui konstruktor Homepage
          builder: (context) => Homepage(
            username: username,
            password: password,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Login'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                // Input Username
                TextFormField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  // Validator untuk memastikan field tidak kosong
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Masukkan Username Anda';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Input Password
                TextFormField(
                  controller: _passwordController,
                  obscureText: true, // Menyembunyikan teks
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                  // Validator untuk memastikan field tidak kosong
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Masukkan Password Anda';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),

                // Tombol Login
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Text('Login'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ----------------- Halaman Utama (Menerima dan Menampilkan Data) -----------------

class Homepage extends StatelessWidget {
  // Variabel untuk menampung data yang dikirim
  final String username;
  final String password;

  // Konstruktor untuk menerima data
  const Homepage({
    super.key,
    required this.username,
    required this.password,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman Utama'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Selamat Datang di Halaman Utama!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 30),
            
            // Menampilkan Username yang Dikirim
            Text(
              'Username yang Anda masukkan:',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            Text(
              username,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),

            // Menampilkan Password yang Dikirim
            Text(
              'Password yang Anda masukkan:',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            Text(
              password,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 40),

            // Tombol untuk kembali ke halaman Login
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Navigator.pop akan menutup (menghapus) Homepage dari stack
                  // dan kembali ke LoginPage
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.logout),
                label: const Text('Logout / Kembali ke Login'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  backgroundColor: Colors.red,
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}