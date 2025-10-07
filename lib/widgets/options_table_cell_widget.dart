import 'package:flutter/material.dart';
import 'package:quadro_de_opcoes/data/options_enum.dart';

class OptionsTableCellWidget extends StatelessWidget {
  const OptionsTableCellWidget(this.data, {super.key});

  final MapEntry<OptionsEnum, int> data;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          data.key.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          data.value.toString(),
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
