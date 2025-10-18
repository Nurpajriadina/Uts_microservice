import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:appberitaa_flutter/api/services.dart';
import 'package:appberitaa_flutter/screen/register.dart';
import 'package:appberitaa_flutter/screen/pegawai/page_list_pegawai.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isLoading = false;
  final apiService = ApiService();

  void handleLogin() async {
    setState(() => isLoading = true);

    final res = await apiService.login(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    setState(() => isLoading = false);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(res['message'] ?? 'Terjadi kesalahan.'),
        backgroundColor:
            res['isSuccess'].toString() == 'true' ? Colors.brown.shade300 : Colors.red.shade300,
      ),
    );

    if (res['isSuccess'].toString() == 'true') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const ListPegawaiPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.brown.shade50,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            decoration: BoxDecoration(
              color: Colors.brown.shade100,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.brown.withOpacity(0.2),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // === Header / Logo ===
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.brown.shade200,
                  child: const Icon(
                    Icons.account_circle_rounded, // <-- ikon baru
                    color: Colors.brown,
                    size: 50,
                  ),
                ),
                const SizedBox(height: 20),

                Text(
                  'Sistem Pegawai',
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown.shade700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Masuk untuk mengelola data pegawai',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.brown.shade400,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 30),

                // === Email Input ===
                TextField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email Pegawai',
                    prefixIcon: const Icon(Icons.email_outlined, color: Colors.brown),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.brown.shade50,
                  ),
                ),
                const SizedBox(height: 16),

                // === Password Input ===
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Kata Sandi',
                    prefixIcon: const Icon(Icons.lock_outline, color: Colors.brown),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.brown.shade50,
                  ),
                ),
                const SizedBox(height: 24),

                // === Tombol Login ===
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: isLoading ? null : handleLogin,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      backgroundColor: Colors.brown.shade400,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Icon(Icons.login, color: Colors.white),
                    label: Text(
                      isLoading ? 'Memproses...' : 'Masuk',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),

                // === Register ===
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Belum punya akun?",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.brown.shade600,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const RegisterPage()),
                        );
                      },
                      child: Text(
                        "Daftar",
                        style: GoogleFonts.poppins(
                          color: Colors.brown.shade700,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),
                Text(
                  '© 2025 Sistem Kepegawaian',
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: Colors.brown.shade300,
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
