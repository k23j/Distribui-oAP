import 'package:flutter/material.dart';
import 'package:quadro_de_opcoes/data/options_enum.dart';
import 'package:quadro_de_opcoes/data/options_map.dart';
import 'package:quadro_de_opcoes/screens/home_screen.dart';
import 'package:quadro_de_opcoes/widgets/options_table_cell_widget.dart';

class OptionsTableWidget extends StatelessWidget {
  const OptionsTableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MapEntry<OptionsEnum, int>> optionsList = optionsMap.entries
        .toList();
    List<TableRow> tableRows = [];

    for (int i = 0; i < optionsMap.length; i += 4) {
      tableRows.add(
        TableRow(
          children: List.generate(4, (j) {
            int index = i + j;
            if (index < optionsMap.length) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: OptionsTableCellWidget(optionsList[index]),
              );
            } else {
              return const SizedBox.shrink();
            }
          }),
        ),
      );
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Table(
          defaultColumnWidth: FixedColumnWidth(192),
          border: TableBorder.all(),
          children: tableRows,
        ),
      ),
    );
  }
}
