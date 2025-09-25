import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../widgets/topic_section.dart';
import '../widgets/code_example.dart';
import '../widgets/interactive_demo.dart';

class DebuggingScreen extends StatelessWidget {
  const DebuggingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Debugging Code'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopicSection(
              title: 'Definisi Debugging',
              content: 'Debugging adalah proses menemukan dan memperbaiki bug atau error dalam kode. Ini melibatkan identifikasi masalah, analisis penyebab, dan implementasi solusi untuk memastikan aplikasi berjalan sesuai yang diharapkan.',
            ),

            const TopicSection(
              title: 'Langkah-langkah Debugging',
              content: 'Proses debugging yang efektif mengikuti langkah-langkah sistematis:',
            ),

            _buildDebuggingSteps(),

            const TopicSection(
              title: 'Debug Tools di Flutter',
              content: 'Flutter menyediakan berbagai tools untuk membantu debugging:',
            ),

            _buildDebugTools(),

            const TopicSection(
              title: 'Print Debugging',
              content: 'Teknik debugging paling sederhana menggunakan print statements:',
            ),

            const CodeExample(
              title: 'Print Debugging Examples',
              code: '''void printDebuggingExample() {
  // Basic print
  print('Debug: Function started');
  
  List<String> items = ['apple', 'banana', 'cherry'];
  print('Debug: Items count: \${items.length}');
  
  // Print with timestamp
  print('\${DateTime.now()}: Processing items');
  
  for (int i = 0; i < items.length; i++) {
    print('Debug: Processing item \$i: \${items[i]}');
  }
  
  // Print variables
  String selectedItem = items.first;
  print('Debug: Selected item = \$selectedItem');
  
  // Conditional debugging
  bool debugMode = kDebugMode;
  if (debugMode) {
    print('Debug mode is ON');
  }
}

// Advanced print with debugPrint
void advancedPrintExample() {
  // debugPrint better for large outputs
  debugPrint('This is debug print - better for long text');
  
  // Print object details
  User user = User('John', 25);
  debugPrint('User: \${user.toString()}');
  
  // Print with stack trace
  debugPrintStack(label: 'Current stack trace');
}

class User {
  final String name;
  final int age;
  
  User(this.name, this.age);
  
  @override
  String toString() => 'User(name: \$name, age: \$age)';
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Logging dengan Logger',
              content: 'Menggunakan package logger untuk logging yang lebih advanced:',
            ),

            const CodeExample(
              title: 'Logger Implementation',
              code: '''// Add to pubspec.yaml:
// dependencies:
//   logger: ^2.0.0

import 'package:logger/logger.dart';

class AppLogger {
  static final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2, // number of method calls to be displayed
      errorMethodCount: 8, // number of method calls if stacktrace is provided
      lineLength: 120, // width of the output
      colors: true, // Colorful log messages
      printEmojis: true, // Print an emoji for each log message
      printTime: true // Should each log print contain a timestamp
    ),
  );

  static void debug(String message) {
    _logger.d(message);
  }

  static void info(String message) {
    _logger.i(message);
  }

  static void warning(String message) {
    _logger.w(message);
  }

  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  static void verbose(String message) {
    _logger.v(message);
  }
}

// Usage example
class DataService {
  Future<List<String>> fetchData() async {
    AppLogger.info('Starting data fetch');
    
    try {
      // Simulate API call
      await Future.delayed(Duration(seconds: 2));
      
      List<String> data = ['item1', 'item2', 'item3'];
      AppLogger.debug('Fetched \${data.length} items');
      
      return data;
    } catch (e, stackTrace) {
      AppLogger.error('Failed to fetch data', e, stackTrace);
      rethrow;
    }
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Breakpoints dan Debugging Tools',
              content: 'Menggunakan breakpoints dan debugging tools yang tersedia:',
            ),

            const CodeExample(
              title: 'Debugging with Breakpoints',
              code: '''import 'dart:developer' as developer;

class DebugExample {
  List<int> numbers = [1, 2, 3, 4, 5];
  
  void processNumbers() {
    // Set a programmatic breakpoint
    developer.debugger(); // Execution will pause here in debug mode
    
    for (int i = 0; i < numbers.length; i++) {
      int current = numbers[i];
      
      // Log with inspect
      developer.log('Processing number: \$current');
      
      // Send custom data to debugger
      developer.inspect(current);
      
      int result = current * 2;
      
      // Timeline event for performance tracking
      developer.Timeline.startSync('number_processing');
      
      // Simulate some work
      _doSomeWork(result);
      
      developer.Timeline.finishSync();
    }
  }
  
  void _doSomeWork(int number) {
    // Add performance monitoring
    developer.Timeline.instantSync('work_started', arguments: {
      'number': number,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    });
    
    // Simulate work
    for (int i = 0; i < 1000000; i++) {
      // Some computation
    }
  }
}

// Widget debugging
class DebugWidget extends StatefulWidget {
  @override
  _DebugWidgetState createState() => _DebugWidgetState();
}

class _DebugWidgetState extends State<DebugWidget> {
  int counter = 0;
  
  @override
  Widget build(BuildContext context) {
    // Debug widget properties
    developer.log('Building DebugWidget with counter: \$counter');
    
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Counter: \$counter'),
            ElevatedButton(
              onPressed: () {
                developer.log('Button pressed, incrementing counter');
                setState(() {
                  counter++;
                });
              },
              child: Text('Increment'),
            ),
          ],
        ),
      ),
    );
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Flutter Inspector',
              content: 'Flutter Inspector adalah tool visual untuk debugging widget tree:',
            ),

            _buildFlutterInspectorFeatures(),

            const TopicSection(
              title: 'Performance Debugging',
              content: 'Tools untuk debugging performance issues:',
            ),

            const CodeExample(
              title: 'Performance Monitoring',
              code: '''import 'dart:developer' as developer;
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';

class PerformanceMonitor {
  static void enablePerformanceOverlay() {
    // Enable performance overlay in debug mode
    if (kDebugMode) {
      // Show performance overlay
      debugProfileBuildsEnabled = true;
      debugProfilePaintsEnabled = true;
    }
  }
  
  static void trackFrameMetrics(VoidCallback callback) {
    // Track frame rendering performance
    SchedulerBinding.instance.addTimingsCallback((timings) {
      for (FrameTiming timing in timings) {
        developer.log('Frame duration: \${timing.totalSpan.inMilliseconds}ms');
        
        if (timing.totalSpan.inMilliseconds > 16) {
          developer.log('WARNING: Frame drop detected!');
        }
      }
    });
    
    callback();
  }
  
  static Future<T> measureAsync<T>(
    String operation, 
    Future<T> Function() function
  ) async {
    final stopwatch = Stopwatch()..start();
    
    developer.Timeline.startSync(operation);
    
    try {
      final result = await function();
      return result;
    } finally {
      developer.Timeline.finishSync();
      stopwatch.stop();
      
      developer.log(
        '\$operation completed in \${stopwatch.elapsedMilliseconds}ms'
      );
    }
  }
  
  static T measureSync<T>(
    String operation, 
    T Function() function
  ) {
    final stopwatch = Stopwatch()..start();
    
    developer.Timeline.startSync(operation);
    
    try {
      final result = function();
      return result;
    } finally {
      developer.Timeline.finishSync();
      stopwatch.stop();
      
      developer.log(
        '\$operation completed in \${stopwatch.elapsedMicroseconds}μs'
      );
    }
  }
}

// Usage example
class OptimizedListWidget extends StatefulWidget {
  @override
  _OptimizedListWidgetState createState() => _OptimizedListWidgetState();
}

class _OptimizedListWidgetState extends State<OptimizedListWidget> {
  List<String> items = [];
  
  @override
  void initState() {
    super.initState();
    _loadItems();
  }
  
  Future<void> _loadItems() async {
    await PerformanceMonitor.measureAsync('load_items', () async {
      // Simulate loading items
      await Future.delayed(Duration(milliseconds: 500));
      
      setState(() {
        items = List.generate(1000, (index) => 'Item \$index');
      });
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return PerformanceMonitor.measureSync('build_list', () {
      return ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(items[index]),
            subtitle: Text('Index: \$index'),
          );
        },
      );
    });
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Demo Interaktif - Debugging Tools',
              content: 'Coba berbagai teknik debugging:',
            ),

            const InteractiveDemo(
              title: 'Debugging Demo',
              child: DebuggingDemo(),
            ),

            _buildDebuggingBestPractices(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDebuggingSteps() {
    final steps = [
      {
        'number': '1',
        'title': 'Identifikasi Masalah',
        'description': 'Reproduksi bug, gathering informasi error',
        'color': Colors.blue,
      },
      {
        'number': '2',
        'title': 'Analisis Kode',
        'description': 'Review code, check logic flow',
        'color': Colors.green,
      },
      {
        'number': '3',
        'title': 'Logging & Breakpoints',
        'description': 'Tambahkan logging, set breakpoints',
        'color': Colors.orange,
      },
      {
        'number': '4',
        'title': 'Testing & Verification',
        'description': 'Test fix, verify tidak ada regression',
        'color': Colors.purple,
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: steps.map((step) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: step['color'] as Color,
                  child: Text(
                    step['number'] as String,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        step['title'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        step['description'] as String,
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

  Widget _buildDebugTools() {
    final tools = [
      {
        'icon': Icons.print,
        'title': 'Print & debugPrint',
        'description': 'Output console logging',
      },
      {
        'icon': Icons.bug_report,
        'title': 'Flutter Inspector',
        'description': 'Visual widget tree debugging',
      },
      {
        'icon': Icons.speed,
        'title': 'Performance Overlay',
        'description': 'Monitor frame rendering',
      },
      {
        'icon': Icons.analytics,
        'title': 'DevTools',
        'description': 'Comprehensive debugging suite',
      },
      {
        'icon': Icons.timeline,
        'title': 'Timeline View',
        'description': 'Performance profiling',
      },
      {
        'icon': Icons.memory,
        'title': 'Memory Inspector',
        'description': 'Memory usage analysis',
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 3,
          children: tools.map((tool) => Card(
            color: Colors.grey[50],
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Icon(
                    tool['icon'] as IconData,
                    color: Colors.purple,
                    size: 24,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          tool['title'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          tool['description'] as String,
                          style: const TextStyle(fontSize: 10),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildFlutterInspectorFeatures() {
    final features = [
      'Widget tree visualization',
      'Widget properties inspector',
      'Performance profiling',
      'Layout explorer',
      'Widget select mode',
      'Constraint debugging',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Flutter Inspector Features:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...features.map((feature) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green, size: 16),
                  const SizedBox(width: 8),
                  Text(feature),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildDebuggingBestPractices() {
    final practices = [
      'Use meaningful variable names untuk easier debugging',
      'Implement proper error handling dengan try-catch',
      'Add logging at key points dalam aplikasi',
      'Use debugger tools instead of hanya print statements',
      'Document your debugging process',
      'Write unit tests to prevent regression bugs',
      'Use version control to track changes',
      'Profile performance regularly',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Best Practices untuk Debugging',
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

class DebuggingDemo extends StatefulWidget {
  const DebuggingDemo({super.key});

  @override
  State<DebuggingDemo> createState() => _DebuggingDemoState();
}

class _DebuggingDemoState extends State<DebuggingDemo> {
  List<String> logs = [];
  int counter = 0;

  void _addLog(String message) {
    final timestamp = DateTime.now().toString().substring(11, 19);
    setState(() {
      logs.add('[$timestamp] $message');
    });
    
    // Also print to console for debugging
    debugPrint('Debug: $message');
  }

  void _increment() {
    _addLog('Button pressed - incrementing counter');
    setState(() {
      counter++;
    });
    _addLog('Counter updated to: $counter');
  }

  void _simulateError() {
    _addLog('Simulating error...');
    try {
      throw Exception('This is a simulated error for debugging');
    } catch (e) {
      _addLog('Error caught: $e');
    }
  }

  void _performHeavyTask() async {
    _addLog('Starting heavy task...');
    
    final stopwatch = Stopwatch()..start();
    
    // Simulate heavy computation
    for (int i = 0; i < 1000000; i++) {
      // Some computation
    }
    
    stopwatch.stop();
    _addLog('Heavy task completed in ${stopwatch.elapsedMilliseconds}ms');
  }

  void _clearLogs() {
    setState(() {
      logs.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Counter: $counter',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _increment,
                child: const Text('Increment'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton(
                onPressed: _simulateError,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Error'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _performHeavyTask,
                child: const Text('Heavy Task'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: ElevatedButton(
                onPressed: _clearLogs,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Clear Logs'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 200,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
                child: const Text(
                  'Debug Log Output',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(8),
                  itemCount: logs.length,
                  itemBuilder: (context, index) {
                    return Text(
                      logs[index],
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 12,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
