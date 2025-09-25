import 'package:flutter/material.dart';
import '../widgets/topic_section.dart';
import '../widgets/code_example.dart';
import '../widgets/interactive_demo.dart';

class ValidationScreen extends StatelessWidget {
  const ValidationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Validasi Input'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopicSection(
              title: 'Pengertian Validasi Input',
              content: 'Validasi input adalah proses memverifikasi dan memvalidasi data yang dimasukkan oleh pengguna sebelum diproses oleh aplikasi. Ini memastikan data yang diterima sesuai dengan format dan kriteria yang diharapkan.',
            ),

            const TopicSection(
              title: 'Pentingnya Validasi Input',
              content: 'Validasi input sangat penting untuk:',
            ),

            _buildValidationImportance(),

            const TopicSection(
              title: 'Jenis-jenis Validasi',
              content: 'Terdapat beberapa jenis validasi yang umum digunakan:',
            ),

            _buildValidationTypes(),

            const TopicSection(
              title: 'Implementasi Validasi di Flutter',
              content: 'Flutter menyediakan beberapa cara untuk melakukan validasi input:',
            ),

            const CodeExample(
              title: 'Basic Form Validation',
              code: '''class ValidationExample extends StatefulWidget {
  @override
  _ValidationExampleState createState() => _ValidationExampleState();
}

class _ValidationExampleState extends State<ValidationExample> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          // Validasi Nama
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Nama Lengkap',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Nama tidak boleh kosong';
              }
              if (value.length < 3) {
                return 'Nama minimal 3 karakter';
              }
              if (!RegExp(r'^[a-zA-Z\\s]+\$').hasMatch(value)) {
                return 'Nama hanya boleh mengandung huruf dan spasi';
              }
              return null;
            },
          ),
          
          SizedBox(height: 16),
          
          // Validasi Email
          TextFormField(
            controller: _emailController,
            decoration: InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Email tidak boleh kosong';
              }
              if (!RegExp(r'^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}\$')
                  .hasMatch(value)) {
                return 'Format email tidak valid';
              }
              return null;
            },
          ),
          
          SizedBox(height: 16),
          
          // Validasi Nomor Telepon
          TextFormField(
            controller: _phoneController,
            decoration: InputDecoration(
              labelText: 'Nomor Telepon',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Nomor telepon tidak boleh kosong';
              }
              if (!RegExp(r'^[+]?[0-9]{10,15}\$').hasMatch(value)) {
                return 'Format nomor telepon tidak valid';
              }
              return null;
            },
          ),
          
          SizedBox(height: 24),
          
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Form valid!')),
                );
              }
            },
            child: Text('Submit'),
          ),
        ],
      ),
    );
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Custom Validator Functions',
              content: 'Anda dapat membuat fungsi validator yang dapat digunakan kembali:',
            ),

            const CodeExample(
              title: 'Reusable Validator Functions',
              code: '''class Validators {
  // Validator untuk nama
  static String? nameValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama tidak boleh kosong';
    }
    if (value.length < 3) {
      return 'Nama minimal 3 karakter';
    }
    if (value.length > 50) {
      return 'Nama maksimal 50 karakter';
    }
    if (!RegExp(r'^[a-zA-Z\\s]+\$').hasMatch(value)) {
      return 'Nama hanya boleh mengandung huruf dan spasi';
    }
    return null;
  }

  // Validator untuk email
  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email tidak boleh kosong';
    }
    
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}\$'
    );
    
    if (!emailRegex.hasMatch(value)) {
      return 'Format email tidak valid';
    }
    return null;
  }

  // Validator untuk password
  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }
    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }
    if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
      return 'Password harus mengandung huruf kecil';
    }
    if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return 'Password harus mengandung huruf besar';
    }
    if (!RegExp(r'(?=.*\\d)').hasMatch(value)) {
      return 'Password harus mengandung angka';
    }
    if (!RegExp(r'(?=.*[@\$!%*?&])').hasMatch(value)) {
      return 'Password harus mengandung karakter khusus';
    }
    return null;
  }

  // Validator untuk nomor telepon Indonesia
  static String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nomor telepon tidak boleh kosong';
    }
    
    // Remove all spaces and special characters
    String cleanPhone = value.replaceAll(RegExp(r'[\\s\\-\\(\\)]'), '');
    
    // Check for Indonesian phone number format
    if (!RegExp(r'^(\\+62|62|0)[\\d]{9,12}\$').hasMatch(cleanPhone)) {
      return 'Format nomor telepon Indonesia tidak valid';
    }
    return null;
  }

  // Validator untuk konfirmasi password
  static String? confirmPasswordValidator(String? value, String? originalPassword) {
    if (value == null || value.isEmpty) {
      return 'Konfirmasi password tidak boleh kosong';
    }
    if (value != originalPassword) {
      return 'Password tidak sama';
    }
    return null;
  }

  // Validator untuk URL
  static String? urlValidator(String? value) {
    if (value == null || value.isEmpty) {
      return null; // URL is optional
    }
    
    final urlRegex = RegExp(
      r'^https?:\\/\\/(www\\.)?[-a-zA-Z0-9@:%._\\+~#=]{1,256}\\.[a-zA-Z0-9()]{1,6}\\b([-a-zA-Z0-9()@:%_\\+.~#?&//=]*)\$'
    );
    
    if (!urlRegex.hasMatch(value)) {
      return 'Format URL tidak valid';
    }
    return null;
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Real-time Validation',
              content: 'Validasi real-time memberikan feedback langsung kepada pengguna:',
            ),

            const CodeExample(
              title: 'Real-time Validation Example',
              code: '''class RealTimeValidationDemo extends StatefulWidget {
  @override
  _RealTimeValidationDemoState createState() => _RealTimeValidationDemoState();
}

class _RealTimeValidationDemoState extends State<RealTimeValidationDemo> {
  final _emailController = TextEditingController();
  String? _emailError;
  bool _isEmailValid = false;

  @override
  void initState() {
    super.initState();
    _emailController.addListener(_validateEmail);
  }

  void _validateEmail() {
    final email = _emailController.text;
    setState(() {
      if (email.isEmpty) {
        _emailError = null;
        _isEmailValid = false;
      } else if (!RegExp(r'^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}\$').hasMatch(email)) {
        _emailError = 'Format email tidak valid';
        _isEmailValid = false;
      } else {
        _emailError = null;
        _isEmailValid = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _emailController,
      decoration: InputDecoration(
        labelText: 'Email',
        errorText: _emailError,
        suffixIcon: _emailController.text.isNotEmpty
            ? Icon(
                _isEmailValid ? Icons.check_circle : Icons.error,
                color: _isEmailValid ? Colors.green : Colors.red,
              )
            : null,
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: _isEmailValid ? Colors.green : Colors.red,
          ),
        ),
      ),
      keyboardType: TextInputType.emailAddress,
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Demo Interaktif',
              content: 'Coba form validasi di bawah ini:',
            ),

            const InteractiveDemo(
              child: ValidationDemo(),
            ),

            _buildValidationBestPractices(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildValidationImportance() {
    final importance = [
      {
        'icon': Icons.security,
        'title': 'Keamanan',
        'description': 'Mencegah serangan injection dan data berbahaya'
      },
      {
        'icon': Icons.data_usage,
        'title': 'Konsistensi Data',
        'description': 'Memastikan data yang tersimpan sesuai format'
      },
      {
        'icon': Icons.person,
        'title': 'User Experience',
        'description': 'Memberikan feedback yang jelas kepada pengguna'
      },
      {
        'icon': Icons.error_outline,
        'title': 'Pencegahan Error',
        'description': 'Mengurangi error yang terjadi saat pemrosesan data'
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: importance.map((item) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              children: [
                Icon(item['icon'] as IconData, color: Colors.blue, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        item['description'] as String,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildValidationTypes() {
    final types = [
      {
        'title': 'Format Validation',
        'description': 'Email, nomor telepon, URL, dll.',
        'color': Colors.green
      },
      {
        'title': 'Length Validation',
        'description': 'Panjang minimum dan maksimum',
        'color': Colors.blue
      },
      {
        'title': 'Range Validation',
        'description': 'Nilai minimum dan maksimum',
        'color': Colors.orange
      },
      {
        'title': 'Required Validation',
        'description': 'Field yang wajib diisi',
        'color': Colors.red
      },
      {
        'title': 'Custom Validation',
        'description': 'Validasi sesuai business logic',
        'color': Colors.purple
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: types.map((type) => Chip(
            label: Text(type['title'] as String),
            backgroundColor: (type['color'] as Color).withOpacity(0.1),
            side: BorderSide(color: type['color'] as Color),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildValidationBestPractices() {
    final practices = [
      'Berikan feedback yang jelas dan spesifik',
      'Validasi di client-side dan server-side',
      'Gunakan regex yang tepat untuk format validation',
      'Pertimbangkan accessibility dalam error messages',
      'Implementasikan debouncing untuk real-time validation',
      'Sanitize input sebelum menyimpan ke database',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Best Practices',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...practices.map((practice) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 20),
                  const SizedBox(width: 8),
                  Expanded(child: Text(practice)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

class ValidationDemo extends StatefulWidget {
  const ValidationDemo({super.key});

  @override
  State<ValidationDemo> createState() => _ValidationDemoState();
}

class _ValidationDemoState extends State<ValidationDemo> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Nama Lengkap',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Nama tidak boleh kosong';
              }
              if (value.length < 3) {
                return 'Nama minimal 3 karakter';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _emailController,
            decoration: const InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Email tidak boleh kosong';
              }
              if (!RegExp(r'^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}\$')
                  .hasMatch(value)) {
                return 'Format email tidak valid';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Form berhasil divalidasi!')),
                );
              }
            },
            child: const Text('Validate'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
