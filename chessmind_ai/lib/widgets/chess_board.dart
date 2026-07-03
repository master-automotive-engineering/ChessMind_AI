import 'package:flutter/material.dart';

class ChessBoardWidget extends StatefulWidget {
  final String? fen;
  final bool isFlipped;
  final bool showCoordinates;
  final Set<String> highlightedSquares;
  final Set<String> validMoves;
  final String? lastMoveFrom;
  final String? lastMoveTo;
  final Function(String from, String to)? onMoveMade;
  final Function(String square)? onSquareSelected;
  final bool interactive;
  final double size;
  
  const ChessBoardWidget({
    super.key,
    this.fen,
    this.isFlipped = false,
    this.showCoordinates = true,
    this.highlightedSquares = const {},
    this.validMoves = const {},
    this.lastMoveFrom,
    this.lastMoveTo,
    this.onMoveMade,
    this.onSquareSelected,
    this.interactive = true,
    this.size = 400,
  });
  
  @override
  State<ChessBoardWidget> createState() => _ChessBoardWidgetState();
}

class _ChessBoardWidgetState extends State<ChessBoardWidget> {
  String? selectedSquare;
  Map<String, String> boardPosition = {};
  
  @override
  void initState() {
    super.initState();
    _loadFen(widget.fen ?? ChessBoardWidget.initialFen);
  }
  
  @override
  void didUpdateWidget(ChessBoardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.fen != widget.fen) {
      _loadFen(widget.fen ?? ChessBoardWidget.initialFen);
    }
  }
  
  static const String initialFen = 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1';
  
  void _loadFen(String fen) {
    final parts = fen.split(' ');
    final rows = parts[0].split('/');
    boardPosition = {};
    
    for (int rank = 0; rank < 8; rank++) {
      int file = 0;
      for (final char in rows[rank].split('')) {
        if (RegExp(r'\d').hasMatch(char)) {
          file += int.parse(char);
        } else {
          final square = '${String.fromCharCode('a'.codeUnitAt(0) + file)}${8 - rank}';
          boardPosition[square] = char;
          file++;
        }
      }
    }
    
    setState(() {});
  }
  
  String _getSquareColor(int file, int rank) {
    final isLight = (file + rank) % 2 == 0;
    return isLight ? '#E8EBEF' : '#7D8796';
  }
  
  Widget _buildSquare(int file, int rank) {
    final square = '${String.fromCharCode('a'.codeUnitAt(0) + file)}${8 - rank}';
    final piece = boardPosition[square];
    final isHighlighted = widget.highlightedSquares.contains(square);
    final isValidMove = widget.validMoves.contains(square);
    final isLastMoveFrom = widget.lastMoveFrom == square;
    final isLastMoveTo = widget.lastMoveTo == square;
    final isSelected = selectedSquare == square;
    
    Color squareColor;
    if (isSelected) {
      squareColor = Colors.yellow.withOpacity(0.6);
    } else if (isLastMoveFrom || isLastMoveTo) {
      squareColor = Colors.red.withOpacity(0.4);
    } else if (isHighlighted) {
      squareColor = Colors.yellow.withOpacity(0.5);
    } else {
      final isLight = (file + rank) % 2 == 0;
      squareColor = isLight ? const Color(0xFFE8EBEF) : const Color(0xFF7D8796);
    }
    
    return GestureDetector(
      onTap: () => _handleSquareTap(square),
      child: Container(
        width: widget.size / 8,
        height: widget.size / 8,
        color: squareColor,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Valid move indicator
            if (isValidMove && piece == null)
              Container(
                width: widget.size / 24,
                height: widget.size / 24,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
              ),
            // Capture indicator
            if (isValidMove && piece != null)
              Container(
                width: widget.size / 8 * 0.9,
                height: widget.size / 8 * 0.9,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.black.withOpacity(0.3),
                    width: 4,
                  ),
                  shape: BoxShape.circle,
                ),
              ),
            // Piece
            if (piece != null)
              Text(
                _getPieceSymbol(piece),
                style: TextStyle(
                  fontSize: widget.size / 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            // Coordinates
            if (widget.showCoordinates && file == 0)
              Positioned(
                left: 2,
                top: 2,
                child: Text(
                  '${8 - rank}',
                  style: TextStyle(
                    fontSize: widget.size / 40,
                    color: (file + rank) % 2 == 0 
                        ? Colors.grey[700] 
                        : Colors.grey[300],
                  ),
                ),
              ),
            if (widget.showCoordinates && rank == 7)
              Positioned(
                right: 2,
                bottom: 2,
                child: Text(
                  String.fromCharCode('a'.codeUnitAt(0) + file),
                  style: TextStyle(
                    fontSize: widget.size / 40,
                    color: (file + rank) % 2 == 0 
                        ? Colors.grey[700] 
                        : Colors.grey[300],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
  
  String _getPieceSymbol(String piece) {
    const pieceSymbols = {
      'K': '♔', 'Q': '♕', 'R': '♖', 'B': '♗', 'N': '♘', 'P': '♙',
      'k': '♚', 'q': '♛', 'r': '♜', 'b': '♝', 'n': '♞', 'p': '♟',
    };
    return pieceSymbols[piece] ?? '';
  }
  
  void _handleSquareTap(String square) {
    if (!widget.interactive) return;
    
    if (selectedSquare == null) {
      final piece = boardPosition[square];
      if (piece != null) {
        setState(() {
          selectedSquare = square;
        });
        widget.onSquareSelected?.call(square);
      }
    } else {
      if (selectedSquare == square) {
        setState(() {
          selectedSquare = null;
        });
      } else {
        // Attempt move
        widget.onMoveMade?.call(selectedSquare!, square);
        setState(() {
          selectedSquare = null;
        });
      }
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final files = widget.isFlipped 
        ? List.generate(8, (i) => 7 - i).toList() 
        : List.generate(8, (i) => i).toList();
    final ranks = widget.isFlipped 
        ? List.generate(8, (i) => i).toList() 
        : List.generate(8, (i) => 7 - i).toList();
    
    return Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[400]!, width: 2),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: ranks.map((rank) {
          return Row(
            children: files.map((file) {
              return _buildSquare(file, rank);
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}
