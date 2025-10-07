import 'package:flutter/material.dart';
import 'package:quadro_de_opcoes/data/participant_list.dart';
import 'package:quadro_de_opcoes/widgets/participant_tile_widget.dart';

class ParticipantListWidget extends StatelessWidget {
  const ParticipantListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,

        direction: Axis.vertical,
        children: participantList
            .map((participant) => ParticipantTileWidget(participant))
            .toList(),
      ),
    );
  }
}
