import 'dart:math';
import 'dart:collection';

typedef Result = ({int moves, String goalBucket, int otherBucket});
typedef State = (int one, int two);

// BFS algorithm
// Complexity:
// at most (bucketOne+1)*(bucketTwo+1) states
// Every State is a Linear Combination ((m*bucketOne + n*bucketTwo)) - which is 

class TwoBucket {
  int bucketOne;
  int bucketTwo;
  final int goal;
  final String startBucket;
  TwoBucket({required this.bucketOne, required this.bucketTwo, required this.goal, required this.startBucket});
  State action(int number, int one, int two)
  {
    if (number == 0) // from two to one
    {
      int fill = min((this.bucketOne - one), two);
      one = one + fill;
      two = two - fill;
    }
    if (number == 1) // from one to two
    {
      int fill = min((this.bucketTwo - two), one);
      two = two + fill;
      one = one - fill;
    }
    if (number == 2) // empty bucket one
    {
      one = 0;
    }
    if (number == 3) // empty bucket two
    {
      two = 0;
    }
    if (number == 4) // fill bucket one
    {
      one = this.bucketOne;
    }
    if (number == 5) // fill bucket two
    {
      two = this.bucketTwo;
    }
    return (one, two);
  }
  
  Result? measure()
  {
    // Pre-Checks (Bézout's Identity)
    // capacity check - goal is bigger than any bucket
    // divisibility check (goal mod gcd(one, two) == 0) - the largest measuring block that divides evenly into both buckets - No matter how many times you add or subtract gcd that doesn't divide goal
    if (this.goal > max(this.bucketOne, this.bucketTwo) || this.goal % this.bucketOne.gcd(this.bucketTwo) != 0)
    {
      throw ArgumentError("impossible");
    }
    int one = 0;
    int two = 0;
    int moves = 0;
    final Set<State> visited = {};
    if (startBucket == "one")
    {
      one = this.bucketOne;
      visited.add((0, this.bucketTwo));
    }
    else if (startBucket == "two")
    {
      two = this.bucketTwo;
      visited.add((this.bucketOne, 0));
    }
    else
    {
      throw ArgumentError("There is no ${this.startBucket} bucket");
    }
    moves++;
    final Queue<(State, int)> queue = Queue()..add(((one, two), moves));
    visited.add((one, two));
    while(queue.isNotEmpty)
    {
      final ((one, two), moves) = queue.removeFirst();
      if (one == goal)
      {
        return (moves: moves, goalBucket: 'one', otherBucket: two);
      }
      if (two == goal)
      {
        return (moves: moves, goalBucket: 'two', otherBucket: one);
      }
      for (int i = 0; i <= 5; i++)
      {
        State next = action(i, one, two);
        if (visited.add(next))
        {
          queue.add((next, moves + 1));
        }
      }
    }
    return null;
  }
}
