import 'package:quadro_de_opcoes/data/options_enum.dart';

class Participant {
  Participant({
    required this.number,
    required this.name,
    required this.fullName,
    required this.grad,
    required this.optionList,
    this.rank,
  });
  final String number;
  final String name;
  final String fullName;
  final double grad;
  int? rank;
  int? sdpRank;

  final Set<OptionsEnum> optionList;

  OptionsEnum selected = OptionsEnum.none;

  void setSelectedOption(
    Map<OptionsEnum, int> optionsMap,
    Map<OptionsEnum, int> sdpRankMap,
  ) {
    for (OptionsEnum option in optionList) {
      if (optionsMap[option] == null) return;
      final int qnt = optionsMap[option]!;
      if (qnt > 0) {
        optionsMap[option] = qnt - 1;
        selected = option;
        if (!sdpRankMap.containsKey(option)) {
          sdpRankMap[option] = 1;
        } else {
          sdpRankMap[option] = sdpRankMap[option]! + 1;
        }

        sdpRank = sdpRankMap[option];
        return;
      }
    }
  }
}
