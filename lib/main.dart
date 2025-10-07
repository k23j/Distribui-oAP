import 'package:flutter/material.dart';
import 'package:quadro_de_opcoes/data/options_enum.dart';
import 'package:quadro_de_opcoes/data/options_map.dart';
import 'package:quadro_de_opcoes/data/participant_list.dart';
import 'package:quadro_de_opcoes/model/participant.dart';
import 'package:quadro_de_opcoes/screens/home_screen.dart';

void main() {
  initData();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: HomeScreen()),
    );
  }
}

void initData() {
  participantList.sort((a, b) => b.grad.compareTo(a.grad));
  for (int i = 0; i < participantList.length; i++) {
    participantList[i].rank = i + 1;
  }

  Map<OptionsEnum, int> map = Map.from(optionsMap);
  Map<OptionsEnum, int> sdpRankMap = {};

  for (Participant participant in participantList) {
    participant.setSelectedOption(map, sdpRankMap);
  }
}
