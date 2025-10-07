import 'package:flutter/material.dart';
import 'package:quadro_de_opcoes/model/participant.dart';

class ParticipantTileWidget extends StatelessWidget {
  const ParticipantTileWidget(this.data, {super.key});

  final Participant data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: Colors.black),
      ),
      child: DefaultTextStyle(
        style: TextStyle(fontSize: 16),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: SizedBox(
                width: 24,
                child: Text(data.rank?.toString() ?? 'null'),
              ),
            ),
            Expanded(
              child: Text(
                data.name,
                textAlign: TextAlign.left,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 12),
            Text(data.selected.title),
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: SizedBox(
                width: 24,
                child: Text(
                  data.sdpRank?.toString() ?? 'Nulo',
                  textAlign: TextAlign.end,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
