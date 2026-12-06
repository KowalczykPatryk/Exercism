import 'dart:collection';

typedef State = (String a, String b, bool turn);

String normalize(Queue<String> q)
{
  String result = "";
  for (String v in q)
  {
    if (["2", "3", "4", "5", "6", "7", "8", "9", "10"].contains(v))
    {
      result += "0";
    }
    else
    {
      result += v;
    }
  }
  return result;
}

int getPenalty(String card) {
  switch (card) {
    case 'J': return 1;
    case 'Q': return 2;
    case 'K': return 3;
    case 'A': return 4;
    default: return 0; // Number cards (2-10)
  }
}

class Camicia {
  Map<String, Object> simulateGame(List<String> deck1, List<String> deck2)
  {
    final a = Queue<String>();
    final b = Queue<String>();
    final pile = Queue<String>();

    a.addAll(deck1);
    b.addAll(deck2);

    final history = Set<State>();

    bool turn = true; // true is A turn and false is B turn
    int round = 1;
    int cards = 0;
    String status = "finished";
    int penalty = 0;

    history.add((normalize(a), normalize(b), turn));
    
    // the starts always from player A
    // loop can only happen between rounds - there is no loop inside round
    // easiest is to check loop by comparing State at the start of the round
    // because this game is predictive - if round starts the same it will end the same and have the same everything in the middle
    while (true)
    {
      // Check if the player whose turn it is has run out of cards
      if ((turn && a.isEmpty) || (!turn && b.isEmpty)) {
        // Active player cannot play means the other player wins the pile
        turn = !turn; // Switch turn to the winner
        if (turn) {
          a.addAll(pile);
        } else {
          b.addAll(pile);
        }
        pile.clear();
        round++;
        break; // Game is finished
      }
      // play top card
      if (turn)
      {
        String card = a.removeFirst();
        pile.addLast(card);
      }
      else
      {
        String card = b.removeFirst();
        pile.addLast(card);
      }
      cards++;
      int prevPenalty = penalty;
      int cardPenalty = getPenalty(pile.last);
      // update turn and penalty
      if (penalty > 0)
      {
        if (cardPenalty == 0)
        {
          penalty--;
        }
        else
        {
          turn = !turn;
          penalty = cardPenalty;
        }
      }
      else
      {
        turn = !turn;
        if (cardPenalty > 0)
        {
          penalty = cardPenalty;
        }
      }
      // next round
      if (prevPenalty != 0 && penalty == 0)
      {
        turn = !turn; // above in "update turn and penalty" getting from penalty > 0 to lower penalty didn't change turns
        if (turn)
        {
          a.addAll(pile);
        }
        else
        {
          b.addAll(pile);
        }
        pile.clear();
        round++;
        // Check if one player now has all the cards
        if (a.isEmpty || b.isEmpty) {
          break; // Game finished
        }
        // loop
        if (!history.add((normalize(a), normalize(b), turn)))
        {
          status = "loop";
          break;
        }
      }
    }
    return {"status": status, "cards": cards, "tricks": round-1};
  }
}
