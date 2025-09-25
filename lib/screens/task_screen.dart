import 'package:flutter/material.dart';
import '../widgets/topic_section.dart';
import '../widgets/interactive_demo.dart';
import '../models/quiz_question.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks & Quiz'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const TopicSection(
              title: 'Sesi Tanya Jawab & Weekly Task',
              content: 'Bagian ini berisi quiz interaktif dan tugas mingguan untuk menguji pemahaman Anda tentang materi Flutter yang telah dipelajari.',
            ),

            _buildTaskCategories(context),

            const TopicSection(
              title: 'Quick Quiz - Testing Knowledge',
              content: 'Quiz cepat untuk menguji pemahaman tentang testing:',
            ),

            const InteractiveDemo(
              title: 'Testing Quiz',
              child: TestingQuiz(),
            ),

            const TopicSection(
              title: 'Quick Quiz - Validation & Error Handling',
              content: 'Quiz tentang validasi input dan error handling:',
            ),

            const InteractiveDemo(
              title: 'Validation & Error Handling Quiz',
              child: ValidationQuiz(),
            ),

            const TopicSection(
              title: 'Programming Challenges',
              content: 'Tantangan programming untuk mengasah skill coding:',
            ),

            _buildProgrammingChallenges(context),

            const TopicSection(
              title: 'Weekly Tasks',
              content: 'Tugas mingguan untuk praktik mendalam:',
            ),

            _buildWeeklyTasks(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCategories(BuildContext context) {
    final categories = [
      {
        'title': 'Interactive Quiz',
        'description': 'Quiz interaktif dengan berbagai topik',
        'icon': Icons.quiz,
        'color': Colors.blue,
        'onTap': () => _showQuizSelection(context),
      },
      {
        'title': 'Coding Challenges',
        'description': 'Tantangan coding untuk mengasah skill',
        'icon': Icons.code,
        'color': Colors.green,
        'onTap': () => _showCodingChallenges(context),
      },
      {
        'title': 'Project Tasks',
        'description': 'Tugas project untuk praktik real-world',
        'icon': Icons.assignment,
        'color': Colors.orange,
        'onTap': () => _showProjectTasks(context),
      },
      {
        'title': 'Performance Lab',
        'description': 'Lab optimasi performa aplikasi',
        'icon': Icons.speed,
        'color': Colors.red,
        'onTap': () => _showPerformanceLab(context),
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          childAspectRatio: 1.2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: categories.map((category) => Card(
            elevation: 2,
            child: InkWell(
              onTap: category['onTap'] as VoidCallback,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      category['icon'] as IconData,
                      size: 48,
                      color: category['color'] as Color,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      category['title'] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      category['description'] as String,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildProgrammingChallenges(BuildContext context) {
    final challenges = [
      {
        'title': 'Challenge 1: Calculator App',
        'description': 'Buat calculator dengan error handling',
        'difficulty': 'Beginner',
        'points': 10,
        'color': Colors.green,
      },
      {
        'title': 'Challenge 2: Form Validation',
        'description': 'Implementasikan comprehensive form validation',
        'difficulty': 'Intermediate',
        'points': 20,
        'color': Colors.orange,
      },
      {
        'title': 'Challenge 3: Optimized List',
        'description': 'Buat list dengan lazy loading dan pagination',
        'difficulty': 'Advanced',
        'points': 30,
        'color': Colors.red,
      },
      {
        'title': 'Challenge 4: Testing Suite',
        'description': 'Buat comprehensive testing suite',
        'difficulty': 'Advanced',
        'points': 25,
        'color': Colors.red,
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: challenges.map((challenge) => Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: challenge['color'] as Color,
                child: Text(
                  '${challenge['points']}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                challenge['title'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(challenge['description'] as String),
              trailing: Chip(
                label: Text(challenge['difficulty'] as String),
                backgroundColor: (challenge['color'] as Color).withOpacity(0.1),
                side: BorderSide(color: challenge['color'] as Color),
              ),
              onTap: () => _showChallengeDetails(context, challenge),
            ),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildWeeklyTasks() {
    final tasks = [
      {
        'week': 'Week 1',
        'title': 'Mastering Unit Tests',
        'description': 'Buat unit test lengkap untuk semua fungsi dalam project calculator',
        'deadline': '7 hari',
        'status': 'active',
      },
      {
        'week': 'Week 2',
        'title': 'Widget Testing Deep Dive',
        'description': 'Implementasikan widget testing untuk aplikasi form validation',
        'deadline': '7 hari',
        'status': 'upcoming',
      },
      {
        'week': 'Week 3',
        'title': 'Error Handling Patterns',
        'description': 'Buat aplikasi dengan comprehensive error handling strategies',
        'deadline': '7 hari',
        'status': 'upcoming',
      },
      {
        'week': 'Week 4',
        'title': 'Performance Optimization Project',
        'description': 'Optimasi aplikasi existing dengan lazy loading dan caching',
        'deadline': '10 hari',
        'status': 'upcoming',
      },
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: tasks.map((task) => Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            color: task['status'] == 'active' 
              ? Colors.blue.shade50 
              : Colors.grey.shade50,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: task['status'] == 'active' ? Colors.blue : Colors.grey,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  task['week'] as String,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                task['title'] as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(task['description'] as String),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    task['status'] == 'active' ? Icons.play_circle : Icons.schedule,
                    color: task['status'] == 'active' ? Colors.blue : Colors.grey,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    task['deadline'] as String,
                    style: const TextStyle(fontSize: 10),
                  ),
                ],
              ),
            ),
          )).toList(),
        ),
      ),
    );
  }

  void _showQuizSelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Pilih Quiz',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.bug_report, color: Colors.green),
              title: const Text('Testing Quiz'),
              subtitle: const Text('10 pertanyaan tentang unit & widget testing'),
              onTap: () {
                Navigator.pop(context);
                _startQuiz(context, 'testing');
              },
            ),
            ListTile(
              leading: const Icon(Icons.check_circle, color: Colors.blue),
              title: const Text('Validation Quiz'),
              subtitle: const Text('8 pertanyaan tentang form validation'),
              onTap: () {
                Navigator.pop(context);
                _startQuiz(context, 'validation');
              },
            ),
            ListTile(
              leading: const Icon(Icons.speed, color: Colors.red),
              title: const Text('Performance Quiz'),
              subtitle: const Text('12 pertanyaan tentang optimasi performa'),
              onTap: () {
                Navigator.pop(context);
                _startQuiz(context, 'performance');
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showCodingChallenges(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Coding Challenges akan segera tersedia!'),
      ),
    );
  }

  void _showProjectTasks(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Project Tasks akan segera tersedia!'),
      ),
    );
  }

  void _showPerformanceLab(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Performance Lab akan segera tersedia!'),
      ),
    );
  }

  void _startQuiz(BuildContext context, String quizType) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => QuizScreen(quizType: quizType),
      ),
    );
  }

  void _showChallengeDetails(BuildContext context, Map<String, dynamic> challenge) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(challenge['title'] as String),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(challenge['description'] as String),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('Difficulty: ${challenge['difficulty']}'),
                const Spacer(),
                Text('Points: ${challenge['points']}'),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Requirements:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text('• Implementasikan sesuai spesifikasi'),
            const Text('• Tambahkan error handling'),
            const Text('• Buat unit tests'),
            const Text('• Dokumentasi kode'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Starting ${challenge['title']}...'),
                ),
              );
            },
            child: const Text('Start Challenge'),
          ),
        ],
      ),
    );
  }
}

class TestingQuiz extends StatefulWidget {
  const TestingQuiz({super.key});

  @override
  State<TestingQuiz> createState() => _TestingQuizState();
}

class _TestingQuizState extends State<TestingQuiz> {
  int currentQuestion = 0;
  int score = 0;
  bool showResult = false;
  List<int> selectedAnswers = [];

  final List<QuizQuestion> questions = [
    QuizQuestion(
      question: 'Apa itu Unit Testing?',
      options: [
        'Testing seluruh aplikasi',
        'Testing fungsi/method individual secara terisolasi',
        'Testing UI interface',
        'Testing database connection',
      ],
      correctAnswer: 1,
      explanation: 'Unit testing fokus pada testing fungsi atau method individual secara terisolasi untuk memastikan mereka bekerja sesuai ekspektasi.',
    ),
    QuizQuestion(
      question: 'Command untuk menjalankan test di Flutter adalah:',
      options: [
        'flutter build',
        'flutter run',
        'flutter test',
        'flutter debug',
      ],
      correctAnswer: 2,
      explanation: 'flutter test adalah command untuk menjalankan semua test dalam project Flutter.',
    ),
    QuizQuestion(
      question: 'Widget Testing digunakan untuk:',
      options: [
        'Testing business logic',
        'Testing database',
        'Testing UI widgets dan interaksi',
        'Testing network calls',
      ],
      correctAnswer: 2,
      explanation: 'Widget Testing digunakan untuk menguji tampilan dan interaksi UI widgets.',
    ),
  ];

  void _selectAnswer(int answerIndex) {
    setState(() {
      if (selectedAnswers.length <= currentQuestion) {
        selectedAnswers.add(answerIndex);
      } else {
        selectedAnswers[currentQuestion] = answerIndex;
      }
    });
  }

  void _nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      _calculateScore();
    }
  }

  void _calculateScore() {
    score = 0;
    for (int i = 0; i < questions.length; i++) {
      if (i < selectedAnswers.length && 
          selectedAnswers[i] == questions[i].correctAnswer) {
        score++;
      }
    }
    setState(() {
      showResult = true;
    });
  }

  void _resetQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      showResult = false;
      selectedAnswers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showResult) {
      return _buildResultView();
    }

    final question = questions[currentQuestion];
    final hasSelectedAnswer = selectedAnswers.length > currentQuestion;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: (currentQuestion + 1) / questions.length,
          backgroundColor: Colors.grey[300],
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
        ),
        const SizedBox(height: 16),
        Text(
          'Question ${currentQuestion + 1} of ${questions.length}',
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          question.question,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ...question.options.asMap().entries.map((entry) {
          final index = entry.key;
          final option = entry.value;
          final isSelected = hasSelectedAnswer && selectedAnswers[currentQuestion] == index;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            color: isSelected ? Colors.blue.shade50 : null,
            child: ListTile(
              leading: Radio<int>(
                value: index,
                groupValue: hasSelectedAnswer ? selectedAnswers[currentQuestion] : null,
                onChanged: (value) => _selectAnswer(value!),
              ),
              title: Text(option),
              onTap: () => _selectAnswer(index),
            ),
          );
        }),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: hasSelectedAnswer ? _nextQuestion : null,
            child: Text(
              currentQuestion < questions.length - 1 ? 'Next' : 'Finish',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultView() {
    final percentage = (score / questions.length * 100).round();
    
    return Column(
      children: [
        const Icon(
          Icons.celebration,
          size: 64,
          color: Colors.green,
        ),
        const SizedBox(height: 16),
        Text(
          'Quiz Completed!',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Your Score: $score/${questions.length} ($percentage%)',
          style: const TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 8),
        Text(
          _getScoreMessage(percentage),
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _resetQuiz,
                child: const Text('Retry Quiz'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: OutlinedButton(
                onPressed: () => _showDetailedResults(context),
                child: const Text('View Details'),
              ),
            ),
          ],
        ),
      ],
    );
  }

  String _getScoreMessage(int percentage) {
    if (percentage >= 90) {
      return 'Excellent! Anda sangat memahami materi testing.';
    } else if (percentage >= 70) {
      return 'Good job! Pemahaman Anda tentang testing cukup baik.';
    } else if (percentage >= 50) {
      return 'Not bad! Masih perlu belajar lebih dalam tentang testing.';
    } else {
      return 'Keep learning! Pelajari kembali materi testing.';
    }
  }

  void _showDetailedResults(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Detailed Results'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: questions.length,
            itemBuilder: (context, index) {
              final question = questions[index];
              final userAnswer = index < selectedAnswers.length 
                ? selectedAnswers[index] 
                : -1;
              final isCorrect = userAnswer == question.correctAnswer;

              return Card(
                color: isCorrect ? Colors.green.shade50 : Colors.red.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Q${index + 1}: ${question.question}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text('Your answer: ${userAnswer >= 0 ? question.options[userAnswer] : "Not answered"}'),
                      Text('Correct answer: ${question.options[question.correctAnswer]}'),
                      const SizedBox(height: 4),
                      Text(
                        question.explanation,
                        style: const TextStyle(fontStyle: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class ValidationQuiz extends StatefulWidget {
  const ValidationQuiz({super.key});

  @override
  State<ValidationQuiz> createState() => _ValidationQuizState();
}

class _ValidationQuizState extends State<ValidationQuiz> {
  int currentQuestion = 0;
  int score = 0;
  bool showResult = false;
  List<int> selectedAnswers = [];

  final List<QuizQuestion> questions = [
    QuizQuestion(
      question: 'Fungsi utama validasi input adalah:',
      options: [
        'Membuat UI lebih menarik',
        'Memastikan data yang dimasukkan sesuai format yang diharapkan',
        'Mempercepat loading aplikasi',
        'Menghemat memori',
      ],
      correctAnswer: 1,
      explanation: 'Validasi input memastikan data yang dimasukkan pengguna sesuai dengan format dan kriteria yang diharapkan.',
    ),
    QuizQuestion(
      question: 'Regex untuk validasi email yang benar adalah:',
      options: [
        r'^[a-zA-Z]+@[a-zA-Z]+$',
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
        r'^[a-zA-Z]+@[a-zA-Z]+\.[a-zA-Z]$',
        r'^.+@.+$',
      ],
      correctAnswer: 1,
      explanation: 'Regex yang benar harus mencakup karakter yang diizinkan di local part, @ symbol, domain, dan TLD dengan panjang minimal 2 karakter.',
    ),
  ];

  // Similar implementation as TestingQuiz but with validation questions
  void _selectAnswer(int answerIndex) {
    setState(() {
      if (selectedAnswers.length <= currentQuestion) {
        selectedAnswers.add(answerIndex);
      } else {
        selectedAnswers[currentQuestion] = answerIndex;
      }
    });
  }

  void _nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      _calculateScore();
    }
  }

  void _calculateScore() {
    score = 0;
    for (int i = 0; i < questions.length; i++) {
      if (i < selectedAnswers.length && 
          selectedAnswers[i] == questions[i].correctAnswer) {
        score++;
      }
    }
    setState(() {
      showResult = true;
    });
  }

  void _resetQuiz() {
    setState(() {
      currentQuestion = 0;
      score = 0;
      showResult = false;
      selectedAnswers.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showResult) {
      final percentage = (score / questions.length * 100).round();
      
      return Column(
        children: [
          const Icon(
            Icons.check_circle,
            size: 64,
            color: Colors.green,
          ),
          const SizedBox(height: 16),
          const Text(
            'Validation Quiz Completed!',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text('Score: $score/${questions.length} ($percentage%)'),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _resetQuiz,
            child: const Text('Retry'),
          ),
        ],
      );
    }

    final question = questions[currentQuestion];
    final hasSelectedAnswer = selectedAnswers.length > currentQuestion;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LinearProgressIndicator(
          value: (currentQuestion + 1) / questions.length,
        ),
        const SizedBox(height: 16),
        Text(
          'Question ${currentQuestion + 1} of ${questions.length}',
          style: const TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 8),
        Text(
          question.question,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),
        ...question.options.asMap().entries.map((entry) {
          final index = entry.key;
          final option = entry.value;
          final isSelected = hasSelectedAnswer && selectedAnswers[currentQuestion] == index;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            color: isSelected ? Colors.blue.shade50 : null,
            child: ListTile(
              leading: Radio<int>(
                value: index,
                groupValue: hasSelectedAnswer ? selectedAnswers[currentQuestion] : null,
                onChanged: (value) => _selectAnswer(value!),
              ),
              title: Text(option),
              onTap: () => _selectAnswer(index),
            ),
          );
        }),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: hasSelectedAnswer ? _nextQuestion : null,
            child: Text(
              currentQuestion < questions.length - 1 ? 'Next' : 'Finish',
            ),
          ),
        ),
      ],
    );
  }
}

class QuizScreen extends StatelessWidget {
  final String quizType;

  const QuizScreen({super.key, required this.quizType});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${_getQuizTitle(quizType)} Quiz'),
        backgroundColor: _getQuizColor(quizType),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildQuizContent(),
      ),
    );
  }

  String _getQuizTitle(String type) {
    switch (type) {
      case 'testing':
        return 'Testing';
      case 'validation':
        return 'Validation';
      case 'performance':
        return 'Performance';
      default:
        return 'Quiz';
    }
  }

  Color _getQuizColor(String type) {
    switch (type) {
      case 'testing':
        return Colors.green;
      case 'validation':
        return Colors.blue;
      case 'performance':
        return Colors.red;
      default:
        return Colors.teal;
    }
  }

  Widget _buildQuizContent() {
    switch (quizType) {
      case 'testing':
        return const TestingQuiz();
      case 'validation':
        return const ValidationQuiz();
      default:
        return const Center(
          child: Text('Quiz not implemented yet'),
        );
    }
  }
}
