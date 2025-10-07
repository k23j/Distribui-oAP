import 'package:flutter/material.dart';
import 'package:quadro_de_opcoes/widgets/options_table_widget.dart';
import 'package:quadro_de_opcoes/widgets/participant_list_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        OptionsTableWidget(),
        Expanded(child: ParticipantListWidget()),
      ],
    );
  }
}
