import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/chess_board.dart';
import '../widgets/stats_widgets.dart';

class PuzzleTrainerScreen extends StatefulWidget {
  const PuzzleTrainerScreen({super.key});
  
  @override
  State<PuzzleTrainerScreen> createState() => _PuzzleTrainerScreenState();
}

class _PuzzleTrainerScreenState extends State<PuzzleTrainerScreen> {
  int currentPuzzleIndex = 0;
  bool isSolved = false;
  bool showHint = false;
  bool showSolution = false;
  String? selectedSquare;
  List<String> userMoves = [];
  
  final List<Map<String, dynamic>> puzzles = [
    {
      'fen': 'r1bqkb1r/pppp1ppp/2n2n2/4p3/2B1P3/5N2/PPPP1PPP/RNBQK2R w KQkq - 4 4',
      'solution': ['Bxf7+', 'Kxf7', 'Nxe5+'],
      'description': 'Find the winning combination',
      'difficulty': 3,
      'type': 'Sacrifice',
      'hint': 'Look for a bishop sacrifice on f7',
    },
    {
      'fen': 'rnbqkbnr/pp1ppppp/8/2p5/4P3/5N2/PPPP1PPP/RNBQKB1R b KQkq - 1 2',
      'solution': ['Nc6', 'd4', 'cxd4'],
      'description': 'Develop your knight',
      'difficulty': 1,
      'type': 'Opening',
      'hint': 'Develop pieces in the opening',
    },
    {
      'fen': '8/8/8/8/8/5k2/5R2/5K2 w - - 0 1',
      'solution': ['Rf3+'],
      'description': 'Force the king to the edge',
      'difficulty': 2,
      'type': 'Endgame',
      'hint': 'Use your rook to restrict the king',
    },
  ];
  
  Map<String, dynamic> get currentPuzzle => puzzles[currentPuzzleIndex];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tactical Trainer'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),
      body: Row(
        children: [
          // Left panel - Board and puzzle
          Expanded(
            flex: 3,
            child: Column(
              children: [
                // Puzzle info bar
                Container(
                  padding: const EdgeInsets.all(16),
                  color: ChessMindTheme.darkSurface,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Puzzle ${currentPuzzleIndex + 1}/${puzzles.length}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            currentPuzzle['description'],
                            style: TextStyle(
                              color: ChessMindTheme.darkTextSecondary,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          _buildDifficultyStars(currentPuzzle['difficulty']),
                          const SizedBox(width: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: ChessMindTheme.primaryColor.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              currentPuzzle['type'],
                              style: const TextStyle(
                                color: ChessMindTheme.primaryColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Chess board
                Expanded(
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: ChessBoardWidget(
                        fen: currentPuzzle['fen'],
                        size: MediaQuery.of(context).size.width * 0.4,
                        interactive: !isSolved,
                        onMoveMade: _handleMove,
                      ),
                    ),
                  ),
                ),
                
                // Action buttons
                Container(
                  padding: const EdgeInsets.all(16),
                  color: ChessMindTheme.darkSurface,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () => setState(() => showHint = true),
                        icon: const Icon(Icons.lightbulb_outline),
                        label: const Text('Hint'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ChessMindTheme.accentColor,
                        ),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton.icon(
                        onPressed: _resetPuzzle,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reset'),
                      ),
                      const SizedBox(width: 16),
                      if (isSolved)
                        ElevatedButton.icon(
                          onPressed: _nextPuzzle,
                          icon: const Icon(Icons.arrow_forward),
                          label: const Text('Next Puzzle'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ChessMindTheme.successColor,
                          ),
                        )
                      else
                        ElevatedButton.icon(
                          onPressed: () => setState(() => showSolution = true),
                          icon: const Icon(Icons.visibility),
                          label: const Text('Show Solution'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey[700],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Right panel - Analysis and feedback
          Expanded(
            flex: 2,
            child: Container(
              color: ChessMindTheme.darkSurface,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Feedback card
                    if (isSolved) ...[
                      _buildSuccessCard(),
                      const SizedBox(height: 16),
                    ],
                    
                    // Hint card
                    if (showHint && !isSolved) ...[
                      Card(
                        color: ChessMindTheme.accentColor.withOpacity(0.2),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.lightbulb,
                                color: ChessMindTheme.accentColor,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Hint',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: ChessMindTheme.accentColor,
                                      ),
                                    ),
                                    Text(currentPuzzle['hint']),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    
                    // Solution card
                    if (showSolution) ...[
                      Card(
                        color: ChessMindTheme.primaryColor.withOpacity(0.2),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Solution',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: ChessMindTheme.primaryColor,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ..._buildSolutionMoves(),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    
                    // Move history
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your Moves',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 12),
                            if (userMoves.isEmpty)
                              Text(
                                'Make your first move...',
                                style: TextStyle(
                                  color: ChessMindTheme.darkTextSecondary,
                                ),
                              )
                            else
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: userMoves.asMap().entries.map((entry) {
                                  return Chip(
                                    label: Text(entry.value),
                                    avatar: CircleAvatar(
                                      backgroundColor: ChessMindTheme.primaryColor,
                                      child: Text(
                                        '${entry.key + 1}.',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // AI Coach explanation
                    Card(
                      color: ChessMindTheme.secondaryColor.withOpacity(0.2),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.psychology,
                                  color: ChessMindTheme.secondaryColor,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'AI Coach Says',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: ChessMindTheme.secondaryColor,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              isSolved
                                  ? 'Excellent! You found the tactical motif. This pattern appears frequently in games with similar pawn structures. The key was recognizing the weak back rank.'
                                  : 'Take your time. Look for forcing moves like checks, captures, and threats. What is your opponent\'s last move threatening?',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Training tips
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Training Focus',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 12),
                            _buildTrainingTip(
                              'Pattern Recognition',
                              'Practice identifying common tactical motifs',
                              Icons.auto_graph,
                            ),
                            const Divider(),
                            _buildTrainingTip(
                              'Calculation Depth',
                              'Calculate at least 3 moves ahead',
                              Icons.calculate,
                            ),
                            const Divider(),
                            _buildTrainingTip(
                              'Candidate Moves',
                              'Always consider checks, captures, and threats',
                              Icons.search,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildDifficultyStars(int difficulty) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          index < difficulty ? Icons.star : Icons.star_border,
          color: index < difficulty 
              ? ChessMindTheme.accentColor 
              : ChessMindTheme.darkTextSecondary,
          size: 20,
        );
      }),
    );
  }
  
  Widget _buildSuccessCard() {
    return Card(
      color: ChessMindTheme.successColor.withOpacity(0.2),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(
              Icons.check_circle,
              color: ChessMindTheme.successColor,
              size: 40,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Correct!',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: ChessMindTheme.successColor,
                    ),
                  ),
                  Text(
                    '+15 rating points • Streak: 3',
                    style: TextStyle(
                      color: ChessMindTheme.successColor.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  List<Widget> _buildSolutionMoves() {
    return (currentPuzzle['solution'] as List).asMap().entries.map((entry) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: ChessMindTheme.primaryColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '${entry.key + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              entry.value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }
  
  Widget _buildTrainingTip(String title, String description, IconData icon) {
    return Row(
      children: [
        Icon(icon, size: 20, color: ChessMindTheme.primaryColor),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 12,
                  color: ChessMindTheme.darkTextSecondary,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  
  void _handleMove(String from, String to) {
    final move = '$from-$to';
    setState(() {
      userMoves.add(move);
      // Simplified check - in real app would validate against solution
      if (move == '${currentPuzzle['solution'][0]}') {
        isSolved = true;
      }
    });
  }
  
  void _resetPuzzle() {
    setState(() {
      userMoves.clear();
      isSolved = false;
      showHint = false;
      showSolution = false;
      selectedSquare = null;
    });
  }
  
  void _nextPuzzle() {
    setState(() {
      currentPuzzleIndex = (currentPuzzleIndex + 1) % puzzles.length;
      userMoves.clear();
      isSolved = false;
      showHint = false;
      showSolution = false;
      selectedSquare = null;
    });
  }
}
