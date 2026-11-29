import 'package:flutter/material.dart';

import '../models/checklist_item.dart';

/// Une ligne de la checklist : case à cocher et libellé.
class ChecklistTile extends StatelessWidget {
  final ChecklistItem item;
  final ValueChanged<bool> onChanged;

  const ChecklistTile({super.key, required this.item, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: item.estCoche,
      onChanged: (valeur) => onChanged(valeur ?? false),
      controlAffinity: ListTileControlAffinity.leading,
      title: Text(
        item.libelle,
        style: TextStyle(
          decoration: item.estCoche ? TextDecoration.lineThrough : null,
          color: item.estCoche ? Theme.of(context).disabledColor : null,
        ),
      ),
    );
  }
}