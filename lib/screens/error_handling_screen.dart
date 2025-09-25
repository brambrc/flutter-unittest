import 'package:flutter/material.dart';
import '../widgets/topic_section.dart';
import '../widgets/code_example.dart';
import '../widgets/interactive_demo.dart';

class ErrorHandlingScreen extends StatelessWidget {
  const ErrorHandlingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error Handling'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopicSection(
              title: 'Definisi Error Handling',
              content: 'Error handling adalah proses menangani kesalahan yang mungkin terjadi selama eksekusi program. Ini memungkinkan aplikasi untuk tetap stabil dan memberikan feedback yang tepat kepada pengguna ketika terjadi error.',
            ),

            const TopicSection(
              title: 'Penyebab Error dalam Aplikasi',
              content: 'Error dapat terjadi karena berbagai sebab:',
            ),

            _buildErrorCauses(),

            const TopicSection(
              title: 'Jenis-jenis Error',
              content: 'Dalam Flutter, terdapat beberapa jenis error yang umum terjadi:',
            ),

            _buildErrorTypes(),

            const TopicSection(
              title: 'Try-Catch Block',
              content: 'Try-catch adalah mekanisme dasar untuk menangani error di Dart:',
            ),

            const CodeExample(
              title: 'Basic Try-Catch Example',
              code: '''void basicTryCatchExample() {
  try {
    // Kode yang mungkin menghasilkan error
    int result = 10 ~/ 0; // Division by zero
    print('Hasil: \$result');
  } catch (e) {
    // Menangani error
    print('Error terjadi: \$e');
  } finally {
    // Blok yang selalu dijalankan
    print('Selesai menjalankan operasi');
  }
}

// Try-catch dengan specific exception
void specificExceptionExample() {
  try {
    List<int> numbers = [1, 2, 3];
    print(numbers[5]); // Index out of range
  } on RangeError catch (e) {
    print('Range Error: \${e.message}');
  } on ArgumentError catch (e) {
    print('Argument Error: \${e.message}');
  } catch (e) {
    print('Unknown error: \$e');
  }
}

// Try-catch dengan rethrow
void rethrowExample() {
  try {
    _processData();
  } catch (e) {
    print('Error di level atas: \$e');
    rethrow; // Melempar ulang error
  }
}

void _processData() {
  try {
    throw Exception('Data processing failed');
  } catch (e) {
    print('Error di level bawah: \$e');
    rethrow;
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Error Handling untuk Network Requests',
              content: 'Handling error untuk HTTP requests sangat penting dalam aplikasi mobile:',
            ),

            const CodeExample(
              title: 'Network Error Handling',
              code: '''import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<Map<String, dynamic>> fetchUserData(int userId) async {
    try {
      final response = await http.get(
        Uri.parse('\$baseUrl/users/\$userId'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(
        Duration(seconds: 10),
      );

      return _handleResponse(response);
    } on SocketException {
      throw NetworkException('Tidak ada koneksi internet');
    } on HttpException {
      throw NetworkException('Server tidak dapat dijangkau');
    } on FormatException {
      throw NetworkException('Format response tidak valid');
    } on TimeoutException {
      throw NetworkException('Request timeout');
    } catch (e) {
      throw NetworkException('Terjadi kesalahan: \$e');
    }
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return json.decode(response.body);
      case 400:
        throw BadRequestException('Request tidak valid');
      case 401:
        throw UnauthorizedException('Tidak memiliki akses');
      case 403:
        throw ForbiddenException('Akses ditolak');
      case 404:
        throw NotFoundException('Data tidak ditemukan');
      case 500:
        throw ServerException('Server error');
      default:
        throw NetworkException(
          'Error dengan kode: \${response.statusCode}',
        );
    }
  }
}

// Custom Exception Classes
class NetworkException implements Exception {
  final String message;
  NetworkException(this.message);
  
  @override
  String toString() => 'NetworkException: \$message';
}

class BadRequestException extends NetworkException {
  BadRequestException(String message) : super(message);
}

class UnauthorizedException extends NetworkException {
  UnauthorizedException(String message) : super(message);
}

class ForbiddenException extends NetworkException {
  ForbiddenException(String message) : super(message);
}

class NotFoundException extends NetworkException {
  NotFoundException(String message) : super(message);
}

class ServerException extends NetworkException {
  ServerException(String message) : super(message);
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Error Handling dalam Widget',
              content: 'Menangani error dalam UI Flutter menggunakan ErrorWidget dan try-catch:',
            ),

            const CodeExample(
              title: 'Widget Error Handling',
              code: '''class UserProfileWidget extends StatefulWidget {
  final int userId;
  
  const UserProfileWidget({Key? key, required this.userId}) : super(key: key);

  @override
  _UserProfileWidgetState createState() => _UserProfileWidgetState();
}

class _UserProfileWidgetState extends State<UserProfileWidget> {
  Map<String, dynamic>? userData;
  bool isLoading = false;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final data = await ApiService().fetchUserData(widget.userId);
      setState(() {
        userData = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
      
      // Log error untuk debugging
      print('Error loading user data: \$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    if (errorMessage != null) {
      return _buildErrorWidget();
    }

    if (userData == null) {
      return Center(child: Text('No data available'));
    }

    return _buildUserProfile();
  }

  Widget _buildErrorWidget() {
    return Card(
      color: Colors.red.shade50,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 48),
            SizedBox(height: 16),
            Text(
              'Terjadi kesalahan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            SizedBox(height: 8),
            Text(
              errorMessage!,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.red.shade700),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadUserData,
              child: Text('Coba Lagi'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserProfile() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              userData!['name'] ?? 'Unknown',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(userData!['email'] ?? 'No email'),
            Text(userData!['phone'] ?? 'No phone'),
          ],
        ),
      ),
    );
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Global Error Handling',
              content: 'Flutter menyediakan cara untuk menangani error secara global:',
            ),

            const CodeExample(
              title: 'Global Error Handler',
              code: '''import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  // Menangani error yang tidak tertangkap
  FlutterError.onError = (FlutterErrorDetails details) {
    print('Flutter Error: \${details.exception}');
    print('Stack trace: \${details.stack}');
    
    // Kirim error ke crash reporting service
    // FirebaseCrashlytics.instance.recordFlutterError(details);
  };

  // Menangani error di zone
  runZonedGuarded(
    () {
      runApp(MyApp());
    },
    (Object error, StackTrace stackTrace) {
      print('Zone Error: \$error');
      print('Stack trace: \$stackTrace');
      
      // Kirim error ke crash reporting service
      // FirebaseCrashlytics.instance.recordError(error, stackTrace);
    },
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Error Handling Demo',
      // Custom error widget
      builder: (context, widget) {
        ErrorWidget.builder = (FlutterErrorDetails details) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, size: 64, color: Colors.red),
                  SizedBox(height: 16),
                  Text(
                    'Oops! Something went wrong',
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Please restart the app',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          );
        };
        return widget!;
      },
      home: HomeScreen(),
    );
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Demo Interaktif - Error Handling',
              content: 'Coba berbagai skenario error handling:',
            ),

            const InteractiveDemo(
              title: 'Error Handling Demo',
              child: ErrorHandlingDemo(),
            ),

            _buildErrorHandlingStrategies(),

            _buildBestPractices(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorCauses() {
    final causes = [
      {
        'icon': Icons.input,
        'title': 'Input Pengguna',
        'description': 'Data tidak valid atau format yang salah',
        'color': Colors.blue,
      },
      {
        'icon': Icons.wifi_off,
        'title': 'Koneksi Jaringan',
        'description': 'Timeout, no internet, server down',
        'color': Colors.red,
      },
      {
        'icon': Icons.storage,
        'title': 'Penyimpanan',
        'description': 'Disk penuh, permission denied',
        'color': Colors.green,
      },
      {
        'icon': Icons.code,
        'title': 'Logic Error',
        'description': 'Bug dalam kode, kondisi yang tidak terduga',
        'color': Colors.purple,
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: causes.map((cause) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              children: [
                Icon(
                  cause['icon'] as IconData,
                  color: cause['color'] as Color,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cause['title'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        cause['description'] as String,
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

  Widget _buildErrorTypes() {
    final types = [
      {
        'title': 'Runtime Error',
        'description': 'Terjadi saat aplikasi berjalan',
        'examples': ['NullPointerException', 'IndexOutOfBounds', 'NetworkError'],
        'color': Colors.red,
      },
      {
        'title': 'Logical Error',
        'description': 'Error dalam logika bisnis',
        'examples': ['Wrong calculation', 'Incorrect flow', 'Data inconsistency'],
        'color': Colors.orange,
      },
      {
        'title': 'Network Error',
        'description': 'Error terkait koneksi internet',
        'examples': ['Timeout', 'DNS failure', 'Server error'],
        'color': Colors.blue,
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: types.map((type) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 20,
                      color: type['color'] as Color,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      type['title'] as String,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(left: 12.0),
                  child: Text(
                    type['description'] as String,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.only(left: 12.0),
                  child: Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: (type['examples'] as List<String>)
                        .map((example) => Chip(
                              label: Text(example),
                              backgroundColor: (type['color'] as Color).withOpacity(0.1),
                            ))
                        .toList(),
                  ),
                ),
              ],
            ),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildErrorHandlingStrategies() {
    final strategies = [
      'Gunakan try-catch untuk menangkap error',
      'Implementasikan fallback mechanism',
      'Berikan pesan error yang informatif',
      'Log error untuk debugging',
      'Gunakan circuit breaker pattern',
      'Implementasikan retry mechanism',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Strategi Error Handling',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...strategies.map((strategy) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  const Icon(Icons.arrow_right, color: Colors.orange),
                  const SizedBox(width: 8),
                  Expanded(child: Text(strategy)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildBestPractices() {
    final practices = [
      'Selalu handle expected errors',
      'Jangan ignore exceptions',
      'Provide meaningful error messages',
      'Log errors with context',
      'Implement graceful degradation',
      'Test error scenarios',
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

class ErrorHandlingDemo extends StatefulWidget {
  const ErrorHandlingDemo({super.key});

  @override
  State<ErrorHandlingDemo> createState() => _ErrorHandlingDemoState();
}

class _ErrorHandlingDemoState extends State<ErrorHandlingDemo> {
  String? result;
  bool isLoading = false;

  Future<void> _simulateNetworkError() async {
    setState(() {
      isLoading = true;
      result = null;
    });

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));
      
      // Simulate random error
      if (DateTime.now().millisecondsSinceEpoch % 2 == 0) {
        throw Exception('Simulated network error');
      }
      
      setState(() {
        result = 'Success: Data loaded successfully!';
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        result = 'Error: $e';
        isLoading = false;
      });
    }
  }

  void _simulateDivisionError() {
    try {
      int result = 10 ~/ 0;
      setState(() {
        this.result = 'Result: $result';
      });
    } catch (e) {
      setState(() {
        result = 'Error caught: $e';
      });
    }
  }

  void _simulateListError() {
    try {
      List<int> numbers = [1, 2, 3];
      int value = numbers[10]; // Index out of bounds
      setState(() {
        result = 'Value: $value';
      });
    } on RangeError catch (e) {
      setState(() {
        result = 'Range Error: ${e.message}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: isLoading ? null : _simulateNetworkError,
                child: const Text('Network Error'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton(
                onPressed: _simulateDivisionError,
                child: const Text('Division Error'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _simulateListError,
            child: const Text('List Index Error'),
          ),
        ),
        const SizedBox(height: 16),
        if (isLoading)
          const CircularProgressIndicator()
        else if (result != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: result!.startsWith('Error') ? Colors.red.shade50 : Colors.green.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: result!.startsWith('Error') ? Colors.red : Colors.green,
              ),
            ),
            child: Text(
              result!,
              style: TextStyle(
                color: result!.startsWith('Error') ? Colors.red : Colors.green,
              ),
            ),
          ),
      ],
    );
  }
}
