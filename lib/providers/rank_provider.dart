

import 'package:flutter_riverpod/legacy.dart';

enum RankElo {
  BRONZE,
  SILVER,
  GOLD,
  PLATINUM,
  DIAMOND,
}


class Rank  {
  Rank({required this.points, required this.rankElo});

  int points;
  RankElo rankElo;
}



class RankProviderNotifier extends StateNotifier<Rank> {
  RankProviderNotifier() : super(Rank(points: 0, rankElo: RankElo.BRONZE));


  void _completeTask() {

  }
}


// Provider
final rankNotifierProvider =
    StateNotifierProvider<RankProviderNotifier, Rank>((ref) {
  return RankProviderNotifier();
});