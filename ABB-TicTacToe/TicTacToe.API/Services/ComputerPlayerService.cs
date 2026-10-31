namespace TicTacToe.API.Services
{
    public class ComputerPlayerService
    {
        private static readonly int[][] WinningCombinations =
        {
            new[] { 0, 1, 2 },
            new[] { 3, 4, 5 },
            new[] { 6, 7, 8 },
            new[] { 0, 3, 6 },
            new[] { 1, 4, 7 },
            new[] { 2, 5, 8 },
            new[] { 0, 4, 8 },
            new[] { 2, 4, 6 }
        };

        // Minimax: evaluates every possible game continuation and picks the move
        // with the best guaranteed outcome for O. On a 3x3 board the search tree
        // is small enough that no depth limit or alpha-beta pruning is needed.
        // Result: the computer never loses — it wins when the opponent makes a
        // mistake and draws against perfect play.
        public int GetBestMove(string[] board)
        {
            var bestScore = int.MinValue;
            var bestMove = -1;

            for (var i = 0; i < board.Length; i++)
            {
                if (!string.IsNullOrEmpty(board[i])) continue;

                board[i] = "O";
                var score = Minimax(board, depth: 0, isMaximising: false);
                board[i] = string.Empty;

                if (score > bestScore)
                {
                    bestScore = score;
                    bestMove = i;
                }
            }

            if (bestMove == -1)
                throw new InvalidOperationException("No empty cells available for a move.");

            return bestMove;
        }

        // Returns a score from O's perspective:
        //   +10 - depth  →  O wins (sooner wins score higher)
        //   -10 + depth  →  X wins (later losses score higher)
        //    0           →  draw
        private int Minimax(string[] board, int depth, bool isMaximising)
        {
            var result = Evaluate(board);
            if (result.HasValue)
                return result.Value - depth * Math.Sign(result.Value);

            if (isMaximising)
            {
                var best = int.MinValue;
                for (var i = 0; i < board.Length; i++)
                {
                    if (!string.IsNullOrEmpty(board[i])) continue;
                    board[i] = "O";
                    best = Math.Max(best, Minimax(board, depth + 1, isMaximising: false));
                    board[i] = string.Empty;
                }
                return best;
            }
            else
            {
                var best = int.MaxValue;
                for (var i = 0; i < board.Length; i++)
                {
                    if (!string.IsNullOrEmpty(board[i])) continue;
                    board[i] = "X";
                    best = Math.Min(best, Minimax(board, depth + 1, isMaximising: true));
                    board[i] = string.Empty;
                }
                return best;
            }
        }

        // Returns +10 if O has won, -10 if X has won, 0 for a draw, null if still in progress.
        private static int? Evaluate(string[] board)
        {
            foreach (var combo in WinningCombinations)
            {
                var a = board[combo[0]];
                if (!string.IsNullOrEmpty(a) && a == board[combo[1]] && a == board[combo[2]])
                    return a == "O" ? 10 : -10;
            }

            return board.Any(string.IsNullOrEmpty) ? null : 0;
        }
    }
}
