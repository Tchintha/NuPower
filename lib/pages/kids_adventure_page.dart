import 'dart:math';

import 'package:flutter/material.dart';

import '../ui/portal_components.dart';
import '../ui/portal_design.dart';

enum _AdventureMode { quiz, memory, puzzle }

class KidsAdventurePage extends StatefulWidget {
  const KidsAdventurePage({super.key});

  @override
  State<KidsAdventurePage> createState() => _KidsAdventurePageState();
}

class _KidsAdventurePageState extends State<KidsAdventurePage> {
  final _random = Random();

  final List<_QuizQuestion> _quizQuestions = const [
    _QuizQuestion(
      question: 'What is uranium?',
      options: [
        'A type of dinosaur',
        'A metal found in rocks',
        'A kind of food',
        'A color',
      ],
      correctIndex: 1,
      explanation:
          'Uranium is a special metal found naturally in rocks and soil.',
    ),
    _QuizQuestion(
      question: 'Which country is famous for uranium mining in Africa?',
      options: ['Egypt', 'Namibia', 'Morocco', 'Kenya'],
      correctIndex: 1,
      explanation: 'Namibia is one of the world\'s largest uranium producers.',
    ),
    _QuizQuestion(
      question: 'What happens when uranium atoms split?',
      options: [
        'They disappear',
        'They release energy',
        'They turn into water',
        'They become bigger',
      ],
      correctIndex: 1,
      explanation:
          'When uranium atoms split, they release lots of energy that can make electricity.',
    ),
    _QuizQuestion(
      question: 'What do we call energy that does not pollute the air?',
      options: ['Dirty energy', 'Clean energy', 'Old energy', 'Slow energy'],
      correctIndex: 1,
      explanation:
          'Clean energy includes nuclear, solar, and wind power that do not create pollution.',
    ),
    _QuizQuestion(
      question: 'Which floating technology is usually placed on dams?',
      options: [
        'Floating solar',
        'Floating wind',
        'Floating nuclear',
        'Wave energy',
      ],
      correctIndex: 0,
      explanation:
          'Floating solar projects are often installed on reservoirs and dams where they save land and reduce evaporation.',
    ),
    _QuizQuestion(
      question: 'What is the center of an atom called?',
      options: ['The shell', 'The nucleus', 'The electron', 'The proton'],
      correctIndex: 1,
      explanation: 'The nucleus is at the center of every atom.',
    ),
    _QuizQuestion(
      question: 'What tiny particles zoom around the nucleus?',
      options: ['Neutrons', 'Protons', 'Electrons', 'Atoms'],
      correctIndex: 2,
      explanation:
          'Electrons are tiny particles that orbit the nucleus like planets.',
    ),
    _QuizQuestion(
      question: 'Nuclear power plants make electricity without creating what?',
      options: ['Heat', 'Light', 'Air pollution', 'Noise'],
      correctIndex: 2,
      explanation:
          'Nuclear power plants produce electricity without creating air pollution.',
    ),
  ];

  _AdventureMode _mode = _AdventureMode.quiz;

  int _quizIndex = 0;
  int _quizScore = 0;
  int? _selectedQuizAnswer;
  bool _quizAnswered = false;
  bool _quizFinished = false;

  late List<_MemoryCard> _memoryCards;
  int? _firstMemorySelection;
  bool _memoryBusy = false;
  int _memoryMatches = 0;

  List<List<int>> _puzzleBoard = [];
  int _puzzleMoves = 0;
  bool _puzzleSolved = false;

  @override
  void initState() {
    super.initState();
    _resetMemoryGame();
    _resetPuzzleGame();
  }

  void _selectMode(_AdventureMode mode) {
    setState(() {
      _mode = mode;
    });
  }

  void _resetQuiz() {
    setState(() {
      _quizIndex = 0;
      _quizScore = 0;
      _selectedQuizAnswer = null;
      _quizAnswered = false;
      _quizFinished = false;
    });
  }

  void _answerQuiz(int answerIndex) {
    if (_quizAnswered || _quizFinished) {
      return;
    }

    final question = _quizQuestions[_quizIndex];
    setState(() {
      _selectedQuizAnswer = answerIndex;
      _quizAnswered = true;
      if (answerIndex == question.correctIndex) {
        _quizScore += 1;
      }
    });
  }

  void _nextQuizQuestion() {
    if (!_quizAnswered) {
      return;
    }

    if (_quizIndex < _quizQuestions.length - 1) {
      setState(() {
        _quizIndex += 1;
        _selectedQuizAnswer = null;
        _quizAnswered = false;
      });
      return;
    }

    setState(() {
      _quizFinished = true;
    });
  }

  void _resetMemoryGame() {
    final symbols = ['⚛️', '☢️', '🔬', '⚡', '🏭', '🌱', '💡', '🔋'];
    final cards = [...symbols, ...symbols]..shuffle(_random);

    _memoryCards = cards
        .asMap()
        .entries
        .map(
          (entry) => _MemoryCard(id: entry.key, symbol: entry.value),
        )
        .toList(growable: false);
    _firstMemorySelection = null;
    _memoryBusy = false;
    _memoryMatches = 0;
  }

  Future<void> _handleMemoryTap(int index) async {
    if (_memoryBusy) {
      return;
    }

    final selectedCard = _memoryCards[index];
    if (selectedCard.flipped || selectedCard.matched) {
      return;
    }

    setState(() {
      selectedCard.flipped = true;
    });

    if (_firstMemorySelection == null) {
      _firstMemorySelection = index;
      return;
    }

    final firstIndex = _firstMemorySelection!;
    final firstCard = _memoryCards[firstIndex];

    if (firstCard.symbol == selectedCard.symbol) {
      setState(() {
        firstCard.matched = true;
        selectedCard.matched = true;
        _memoryMatches += 1;
        _firstMemorySelection = null;
      });

      if (_memoryMatches == _memoryCards.length ~/ 2 && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Memory game complete!')),
        );
      }
      return;
    }

    setState(() {
      _memoryBusy = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 650));
    if (!mounted) {
      return;
    }

    setState(() {
      firstCard.flipped = false;
      selectedCard.flipped = false;
      _firstMemorySelection = null;
      _memoryBusy = false;
    });
  }

  void _resetPuzzleGame() {
    _puzzleBoard = [
      [1, 2, 3],
      [4, 5, 6],
      [7, 8, 0],
    ];
    _puzzleMoves = 0;
    _puzzleSolved = false;

    for (var i = 0; i < 90; i++) {
      _shufflePuzzleOnce();
    }
  }

  void _shufflePuzzleOnce() {
    final blank = _findBlank();
    final options = _adjacentPositions(blank.row, blank.col);
    final chosen = options[_random.nextInt(options.length)];
    _swapPuzzleTiles(blank.row, blank.col, chosen.row, chosen.col);
  }

  ({int row, int col}) _findBlank() {
    for (var row = 0; row < _puzzleBoard.length; row++) {
      for (var col = 0; col < _puzzleBoard[row].length; col++) {
        if (_puzzleBoard[row][col] == 0) {
          return (row: row, col: col);
        }
      }
    }
    return (row: 2, col: 2);
  }

  List<({int row, int col})> _adjacentPositions(int row, int col) {
    final positions = <({int row, int col})>[];

    if (row > 0) positions.add((row: row - 1, col: col));
    if (row < 2) positions.add((row: row + 1, col: col));
    if (col > 0) positions.add((row: row, col: col - 1));
    if (col < 2) positions.add((row: row, col: col + 1));

    return positions;
  }

  void _swapPuzzleTiles(int rowA, int colA, int rowB, int colB) {
    final temp = _puzzleBoard[rowA][colA];
    _puzzleBoard[rowA][colA] = _puzzleBoard[rowB][colB];
    _puzzleBoard[rowB][colB] = temp;
  }

  bool _isPuzzleSolved() {
    const solved = [
      [1, 2, 3],
      [4, 5, 6],
      [7, 8, 0],
    ];

    for (var row = 0; row < 3; row++) {
      for (var col = 0; col < 3; col++) {
        if (_puzzleBoard[row][col] != solved[row][col]) {
          return false;
        }
      }
    }
    return true;
  }

  void _movePuzzleTile(int row, int col) {
    if (_puzzleSolved) {
      return;
    }

    final blank = _findBlank();
    final canMove = (row - blank.row).abs() + (col - blank.col).abs() == 1;
    if (!canMove) {
      return;
    }

    setState(() {
      _swapPuzzleTiles(row, col, blank.row, blank.col);
      _puzzleMoves += 1;
      _puzzleSolved = _isPuzzleSolved();
    });

    if (_puzzleSolved && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Puzzle solved!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentQuestion = _quizQuestions[_quizIndex];

    return SafeArea(
      child: Container(
        decoration:
            const BoxDecoration(gradient: PortalGradients.pageBackground),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  Image.asset(
                    'assets/images/kids-uranium.jpg',
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    height: 220,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xAA08232B), Color(0x551F3A3E)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0x330A6C63),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: const Color(0x5515A085),
                              ),
                            ),
                            child: const Text(
                              'Kids Adventure',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Play, learn, and collect science wins.',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'This mobile version now includes a quiz, a memory game, and a sliding puzzle inspired by the website experience.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.92),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const PortalStatusNotice(
              text:
                  'This page now contains native game logic, so you can test the kids section without needing the website.',
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Quiz'),
                  selected: _mode == _AdventureMode.quiz,
                  onSelected: (_) => _selectMode(_AdventureMode.quiz),
                ),
                ChoiceChip(
                  label: const Text('Memory Match'),
                  selected: _mode == _AdventureMode.memory,
                  onSelected: (_) => _selectMode(_AdventureMode.memory),
                ),
                ChoiceChip(
                  label: const Text('Puzzle'),
                  selected: _mode == _AdventureMode.puzzle,
                  onSelected: (_) => _selectMode(_AdventureMode.puzzle),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (_mode == _AdventureMode.quiz)
              _buildQuizPanel(context, currentQuestion)
            else if (_mode == _AdventureMode.memory)
              _buildMemoryPanel(context)
            else
              _buildPuzzlePanel(context),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0x1A0A6C63)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Adventure Snapshot',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Quiz score: $_quizScore / ${_quizQuestions.length} | Memory matches: $_memoryMatches / ${_memoryCards.length ~/ 2} | Puzzle moves: $_puzzleMoves',
                    style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizPanel(BuildContext context, _QuizQuestion question) {
    final theme = Theme.of(context);
    final progress = (_quizIndex + 1) / _quizQuestions.length;

    if (_quizFinished) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0x1A0A6C63)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Quiz Complete',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const Icon(Icons.emoji_events_rounded, color: Colors.amber),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'You scored $_quizScore out of ${_quizQuestions.length}.',
              style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
            ),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: _quizScore / _quizQuestions.length,
                minHeight: 10,
                backgroundColor: const Color(0xFFE0ECE8),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _resetQuiz,
              child: const Text('Play Again'),
            ),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Quiz Arena',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                '$_quizScore points',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: PortalColors.brandPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 10,
              backgroundColor: const Color(0xFFE0ECE8),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Question ${_quizIndex + 1} of ${_quizQuestions.length}',
            style: theme.textTheme.labelLarge?.copyWith(
              color: PortalColors.textSoft,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            question.question,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < question.options.length; i++) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: _quizAnswered ? null : () => _answerQuiz(i),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    backgroundColor: _selectedQuizAnswer == i
                        ? (i == question.correctIndex
                            ? const Color(0xFFE3F6EF)
                            : const Color(0xFFFCE8E8))
                        : null,
                    side: BorderSide(
                      color: _selectedQuizAnswer == i
                          ? (i == question.correctIndex
                              ? const Color(0xFF0A6C63)
                              : const Color(0xFFB04848))
                          : const Color(0xFFCAD7D2),
                    ),
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(question.options[i]),
                  ),
                ),
              ),
            ),
          ],
          if (_quizAnswered) ...[
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _selectedQuizAnswer == question.correctIndex
                    ? const Color(0xFFE8F7F1)
                    : const Color(0xFFFCECEC),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                _selectedQuizAnswer == question.correctIndex
                    ? 'Correct! ${question.explanation}'
                    : 'Not quite. ${question.explanation}',
                style: const TextStyle(height: 1.4),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _nextQuizQuestion,
              child: Text(
                _quizIndex < _quizQuestions.length - 1
                    ? 'Next Question'
                    : 'Finish Quiz',
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMemoryPanel(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Memory Match',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                '$_memoryMatches / ${_memoryCards.length ~/ 2}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: PortalColors.brandPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Flip two cards and match the science symbols.',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _memoryCards.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              final card = _memoryCards[index];
              final visible = card.flipped || card.matched;

              return GestureDetector(
                onTap: () => _handleMemoryTap(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  decoration: BoxDecoration(
                    gradient: visible ? PortalGradients.brand : null,
                    color: visible ? null : const Color(0xFFE7EEEA),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: visible
                          ? Colors.transparent
                          : const Color(0x1A0A6C63),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    visible ? card.symbol : '❓',
                    style: TextStyle(
                      fontSize: visible ? 24 : 18,
                      color: visible ? Colors.white : PortalColors.textSoft,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 12),
          FilledButton.tonal(
            onPressed: _resetMemoryGame,
            child: const Text('Shuffle Cards'),
          ),
        ],
      ),
    );
  }

  Widget _buildPuzzlePanel(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x1A0A6C63)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Sliding Puzzle',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                '$_puzzleMoves moves',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: PortalColors.brandPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Tap any tile next to the blank space to slide it into place.',
            style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
          ),
          const SizedBox(height: 12),
          AspectRatio(
            aspectRatio: 1,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: 9,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final row = index ~/ 3;
                final col = index % 3;
                final value = _puzzleBoard[row][col];

                return GestureDetector(
                  onTap: value == 0 ? null : () => _movePuzzleTile(row, col),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: value == 0 ? null : PortalGradients.brand,
                      color: value == 0 ? const Color(0xFFE7EEEA) : null,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: value == 0
                            ? const Color(0x1A0A6C63)
                            : Colors.transparent,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: value == 0
                        ? const Icon(Icons.circle_outlined,
                            color: Color(0xFFA1B8B1), size: 20)
                        : Text(
                            '$value',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 22,
                            ),
                          ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          if (_puzzleSolved) ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F7F1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text(
                'Puzzle solved! Great job.',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 12),
          ],
          FilledButton.tonal(
            onPressed: () {
              setState(_resetPuzzleGame);
            },
            child: const Text('Shuffle Puzzle'),
          ),
        ],
      ),
    );
  }
}

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class _MemoryCard {
  _MemoryCard({required this.id, required this.symbol});

  final int id;
  final String symbol;
  bool flipped = false;
  bool matched = false;
}
