import 'package:flutter/material.dart';
import '../widgets/topic_section.dart';
import '../widgets/code_example.dart';
import '../widgets/interactive_demo.dart';

class OptimizationScreen extends StatelessWidget {
  const OptimizationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Optimasi Performa'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopicSection(
              title: 'Optimasi Lazy Loading',
              content: 'Lazy Loading adalah teknik untuk memuat data atau widget hanya ketika dibutuhkan, sehingga meningkatkan performa aplikasi dengan mengurangi waktu loading awal.',
            ),

            _buildLazyLoadingBenefits(),

            const TopicSection(
              title: 'Implementasi Lazy Loading - ListView',
              content: 'ListView.builder secara otomatis mengimplementasikan lazy loading:',
            ),

            const CodeExample(
              title: 'Lazy Loading ListView',
              code: '''class LazyLoadingList extends StatefulWidget {
  @override
  _LazyLoadingListState createState() => _LazyLoadingListState();
}

class _LazyLoadingListState extends State<LazyLoadingList> {
  List<String> items = [];
  bool isLoading = false;
  bool hasMore = true;
  ScrollController _scrollController = ScrollController();
  
  @override
  void initState() {
    super.initState();
    _loadInitialData();
    
    // Listen to scroll position
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= 
          _scrollController.position.maxScrollExtent - 200) {
        _loadMoreData();
      }
    });
  }

  Future<void> _loadInitialData() async {
    setState(() {
      isLoading = true;
    });

    // Simulate API call
    await Future.delayed(Duration(seconds: 1));
    
    setState(() {
      items = List.generate(20, (index) => 'Item \${index + 1}');
      isLoading = false;
    });
  }

  Future<void> _loadMoreData() async {
    if (isLoading || !hasMore) return;
    
    setState(() {
      isLoading = true;
    });

    // Simulate API call
    await Future.delayed(Duration(seconds: 1));
    
    List<String> newItems = List.generate(
      20, 
      (index) => 'Item \${items.length + index + 1}'
    );

    setState(() {
      if (items.length >= 100) {
        hasMore = false; // Stop loading after 100 items
      } else {
        items.addAll(newItems);
      }
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        controller: _scrollController,
        itemCount: items.length + (hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= items.length) {
            // Loading indicator at the end
            return Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          return ListTile(
            title: Text(items[index]),
            subtitle: Text('Index: \$index'),
            leading: CircleAvatar(
              child: Text('\${index + 1}'),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Lazy Loading Images',
              content: 'Optimasi loading gambar dengan placeholder dan caching:',
            ),

            const CodeExample(
              title: 'Lazy Image Loading',
              code: '''class LazyImageGrid extends StatelessWidget {
  final List<String> imageUrls = [
    'https://picsum.photos/300/300?random=1',
    'https://picsum.photos/300/300?random=2',
    'https://picsum.photos/300/300?random=3',
    // ... more URLs
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: imageUrls.length,
      itemBuilder: (context, index) {
        return LazyImageWidget(
          imageUrl: imageUrls[index],
          index: index,
        );
      },
    );
  }
}

class LazyImageWidget extends StatefulWidget {
  final String imageUrl;
  final int index;

  const LazyImageWidget({
    Key? key,
    required this.imageUrl,
    required this.index,
  }) : super(key: key);

  @override
  _LazyImageWidgetState createState() => _LazyImageWidgetState();
}

class _LazyImageWidgetState extends State<LazyImageWidget>
    with AutomaticKeepAliveClientMixin {
  
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.grey[200],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          widget.imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            
            return Container(
              height: 150,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                    SizedBox(height: 8),
                    Text('Loading...'),
                  ],
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: 150,
              color: Colors.red[100],
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error, color: Colors.red),
                  Text('Failed to load'),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

// Advanced image caching with CachedNetworkImage
// Add to pubspec.yaml: cached_network_image: ^3.2.3

import 'package:cached_network_image/cached_network_image.dart';

class CachedLazyImage extends StatelessWidget {
  final String imageUrl;
  
  const CachedLazyImage({Key? key, required this.imageUrl}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      placeholder: (context, url) => Container(
        height: 150,
        color: Colors.grey[200],
        child: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        height: 150,
        color: Colors.red[100],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error, color: Colors.red),
            Text('Failed to load image'),
          ],
        ),
      ),
      fit: BoxFit.cover,
    );
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Pengurangan Frame Drops',
              content: 'Frame drops terjadi ketika aplikasi tidak dapat mempertahankan 60 FPS. Berikut adalah penyebab dan solusinya:',
            ),

            _buildFrameDropsCauses(),

            const TopicSection(
              title: 'Optimasi Build Method',
              content: 'Mengoptimalkan widget build untuk mengurangi rebuild yang tidak perlu:',
            ),

            const CodeExample(
              title: 'Build Method Optimization',
              code: '''// BAD: Creating objects in build method
class BadWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // DON'T: Create objects in build method
    final textStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
    final borderRadius = BorderRadius.circular(8);
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        color: Colors.blue,
      ),
      child: Text('Hello', style: textStyle),
    );
  }
}

// GOOD: Define objects outside build method
class GoodWidget extends StatelessWidget {
  // Define static/const objects outside build
  static const textStyle = TextStyle(
    fontSize: 16, 
    fontWeight: FontWeight.bold
  );
  
  static final borderRadius = BorderRadius.circular(8);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        color: Colors.blue,
      ),
      child: Text('Hello', style: textStyle),
    );
  }
}

// Use const constructors when possible
class OptimizedWidget extends StatelessWidget {
  const OptimizedWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text('Static text'), // const widget
        SizedBox(height: 16), // const widget
        Icon(Icons.star), // const widget
      ],
    );
  }
}

// Separate stateful logic to minimize rebuilds
class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int counter = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // This part never changes - make it const
        const Text(
          'Counter App',
          style: TextStyle(fontSize: 24),
        ),
        
        // Only this part rebuilds when counter changes
        Text('Count: \$counter'),
        
        ElevatedButton(
          onPressed: () => setState(() => counter++),
          child: const Text('Increment'),
        ),
        
        // This part also never changes - separate it
        const _StaticFooter(),
      ],
    );
  }
}

class _StaticFooter extends StatelessWidget {
  const _StaticFooter({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print('Footer built'); // This should only print once
    
    return const Padding(
      padding: EdgeInsets.all(16.0),
      child: Text('This is a static footer'),
    );
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Using AutomaticKeepAliveClientMixin',
              content: 'Mencegah widget rebuild yang tidak perlu dalam ScrollView:',
            ),

            const CodeExample(
              title: 'Keep Alive Implementation',
              code: '''class ExpensiveWidget extends StatefulWidget {
  final int index;
  
  const ExpensiveWidget({Key? key, required this.index}) : super(key: key);

  @override
  _ExpensiveWidgetState createState() => _ExpensiveWidgetState();
}

class _ExpensiveWidgetState extends State<ExpensiveWidget>
    with AutomaticKeepAliveClientMixin {
  
  String? expensiveData;
  
  @override
  bool get wantKeepAlive => true; // Keep this widget alive
  
  @override
  void initState() {
    super.initState();
    _loadExpensiveData();
  }
  
  Future<void> _loadExpensiveData() async {
    print('Loading expensive data for item \${widget.index}');
    
    // Simulate expensive operation
    await Future.delayed(Duration(seconds: 2));
    
    if (mounted) {
      setState(() {
        expensiveData = 'Data for item \${widget.index}';
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    super.build(context); // IMPORTANT: Call super.build
    
    print('Building ExpensiveWidget \${widget.index}');
    
    return Card(
      margin: EdgeInsets.all(8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Item \${widget.index}'),
            SizedBox(height: 8),
            if (expensiveData != null)
              Text(expensiveData!)
            else
              CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

// Usage in ListView
class KeepAliveListView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 100,
      itemBuilder: (context, index) {
        return ExpensiveWidget(index: index);
      },
    );
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Async Operation Optimization',
              content: 'Mengoptimalkan operasi async untuk mencegah blocking UI:',
            ),

            const CodeExample(
              title: 'Async Optimization',
              code: '''import 'dart:isolate';
import 'dart:math';

class AsyncOptimization {
  // BAD: Heavy computation on main thread
  List<int> badHeavyComputation() {
    List<int> result = [];
    for (int i = 0; i < 1000000; i++) {
      result.add(i * i);
    }
    return result;
  }

  // GOOD: Use compute for heavy operations
  static List<int> _heavyComputation(int count) {
    List<int> result = [];
    for (int i = 0; i < count; i++) {
      result.add(i * i);
    }
    return result;
  }

  Future<List<int>> goodHeavyComputation() async {
    return await compute(_heavyComputation, 1000000);
  }

  // Batch processing for better UX
  Future<List<int>> batchProcessing() async {
    List<int> result = [];
    const batchSize = 10000;
    const totalItems = 100000;

    for (int i = 0; i < totalItems; i += batchSize) {
      int endIndex = math.min(i + batchSize, totalItems);
      
      // Process batch
      List<int> batch = [];
      for (int j = i; j < endIndex; j++) {
        batch.add(j * j);
      }
      
      result.addAll(batch);
      
      // Yield control back to UI
      await Future.delayed(Duration(milliseconds: 1));
    }

    return result;
  }
}

// Widget using async operations
class AsyncWidget extends StatefulWidget {
  @override
  _AsyncWidgetState createState() => _AsyncWidgetState();
}

class _AsyncWidgetState extends State<AsyncWidget> {
  List<int>? data;
  bool isLoading = false;
  String? error;
  
  Future<void> _loadData() async {
    setState(() {
      isLoading = true;
      error = null;
    });

    try {
      final asyncOp = AsyncOptimization();
      
      // Use compute to avoid blocking UI
      final result = await asyncOp.goodHeavyComputation();
      
      if (mounted) {
        setState(() {
          data = result;
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          error = e.toString();
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton(
          onPressed: isLoading ? null : _loadData,
          child: Text(isLoading ? 'Loading...' : 'Load Data'),
        ),
        
        if (isLoading)
          CircularProgressIndicator(),
        
        if (error != null)
          Text('Error: \$error', style: TextStyle(color: Colors.red)),
        
        if (data != null)
          Text('Loaded \${data!.length} items'),
      ],
    );
  }
}''',
              language: 'dart',
            ),

            const TopicSection(
              title: 'Demo Interaktif - Performance Optimization',
              content: 'Compare performance dengan dan tanpa optimasi:',
            ),

            const InteractiveDemo(
              title: 'Performance Comparison Demo',
              child: PerformanceDemo(),
            ),

            _buildOptimizationBestPractices(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildLazyLoadingBenefits() {
    final benefits = [
      {
        'icon': Icons.speed,
        'title': 'Performa Loading',
        'description': 'Aplikasi loading lebih cepat karena tidak memuat semua data sekaligus',
        'color': Colors.green,
      },
      {
        'icon': Icons.memory,
        'title': 'Efisiensi Memori',
        'description': 'Menggunakan memori lebih efisien dengan hanya memuat data yang diperlukan',
        'color': Colors.blue,
      },
      {
        'icon': Icons.data_usage,
        'title': 'Hemat Bandwidth',
        'description': 'Mengurangi penggunaan data internet dengan loading bertahap',
        'color': Colors.orange,
      },
      {
        'icon': Icons.person,
        'title': 'User Experience',
        'description': 'Memberikan pengalaman yang lebih smooth dan responsif',
        'color': Colors.purple,
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Manfaat Lazy Loading:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...benefits.map((benefit) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  Icon(
                    benefit['icon'] as IconData,
                    color: benefit['color'] as Color,
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          benefit['title'] as String,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          benefit['description'] as String,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildFrameDropsCauses() {
    final causes = [
      {
        'cause': 'Operasi berat di main thread',
        'solution': 'Gunakan compute() atau Isolate',
        'color': Colors.red,
      },
      {
        'cause': 'Build method yang kompleks',
        'solution': 'Pecah widget menjadi lebih kecil',
        'color': Colors.orange,
      },
      {
        'cause': 'setState() yang berlebihan',
        'solution': 'Gunakan specific state management',
        'color': Colors.blue,
      },
      {
        'cause': 'Animasi yang tidak dioptimasi',
        'solution': 'Gunakan AnimationController dengan baik',
        'color': Colors.green,
      },
      {
        'cause': 'Memori leak',
        'solution': 'Proper disposal of resources',
        'color': Colors.purple,
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Penyebab Frame Drops & Solusinya:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...causes.map((item) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 4,
                    height: 40,
                    color: item['color'] as Color,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Masalah: ${item['cause']}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Solusi: ${item['solution']}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildOptimizationBestPractices() {
    final practices = [
      'Gunakan const constructors untuk widget yang tidak berubah',
      'Avoid creating objects dalam build method',
      'Implement AutomaticKeepAliveClientMixin untuk expensive widgets',
      'Use compute() untuk heavy computations',
      'Implement proper caching strategy',
      'Monitor performance dengan Flutter DevTools',
      'Use ListView.builder untuk large lists',
      'Optimize images dengan format yang tepat',
      'Implement pagination untuk large datasets',
      'Profile aplikasi secara berkala',
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Best Practices Optimasi',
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

class PerformanceDemo extends StatefulWidget {
  const PerformanceDemo({super.key});

  @override
  State<PerformanceDemo> createState() => _PerformanceDemoState();
}

class _PerformanceDemoState extends State<PerformanceDemo> {
  bool useOptimizedVersion = false;
  List<int> data = [];
  bool isLoading = false;
  String? performanceResult;

  Future<void> _runPerformanceTest() async {
    setState(() {
      isLoading = true;
      data.clear();
      performanceResult = null;
    });

    final stopwatch = Stopwatch()..start();

    try {
      if (useOptimizedVersion) {
        // Optimized version - using batch processing
        await _loadDataOptimized();
      } else {
        // Non-optimized version - loading all at once
        await _loadDataNormal();
      }

      stopwatch.stop();
      setState(() {
        performanceResult = 'Completed in ${stopwatch.elapsedMilliseconds}ms';
      });
    } catch (e) {
      setState(() {
        performanceResult = 'Error: $e';
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> _loadDataNormal() async {
    // Simulate heavy computation on main thread
    List<int> result = [];
    for (int i = 0; i < 50000; i++) {
      result.add(i * i);
    }
    
    setState(() {
      data = result;
    });
  }

  Future<void> _loadDataOptimized() async {
    // Optimized version with batching
    List<int> result = [];
    const batchSize = 1000;
    const totalItems = 50000;

    for (int i = 0; i < totalItems; i += batchSize) {
      int endIndex = i + batchSize;
      if (endIndex > totalItems) endIndex = totalItems;
      
      // Process batch
      List<int> batch = [];
      for (int j = i; j < endIndex; j++) {
        batch.add(j * j);
      }
      
      result.addAll(batch);
      
      // Yield control back to UI
      await Future.delayed(const Duration(microseconds: 1));
    }

    setState(() {
      data = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          title: const Text('Use Optimized Version'),
          subtitle: Text(useOptimizedVersion 
            ? 'Using batch processing' 
            : 'Loading all at once'),
          value: useOptimizedVersion,
          onChanged: (value) {
            setState(() {
              useOptimizedVersion = value;
            });
          },
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: isLoading ? null : _runPerformanceTest,
            child: Text(isLoading ? 'Processing...' : 'Run Performance Test'),
          ),
        ),
        const SizedBox(height: 16),
        if (isLoading)
          const Column(
            children: [
              CircularProgressIndicator(),
              SizedBox(height: 8),
              Text('Processing data...'),
            ],
          )
        else if (performanceResult != null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.green),
            ),
            child: Column(
              children: [
                Text(
                  performanceResult!,
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text('Generated ${data.length} items'),
              ],
            ),
          ),
      ],
    );
  }
}
