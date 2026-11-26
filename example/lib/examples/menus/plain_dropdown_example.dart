import 'package:flutter/widgets.dart';
import 'package:neutral_ui/neutral_ui.dart';

const Color _ink = Color(0xFF142C2A);
const Color _muted = Color(0xFF657B77);
const Color _accent = Color(0xFF087F6D);
const Color _line = Color(0xFFCFDDD4);
const List<BoxShadow> _focusRing = <BoxShadow>[
  BoxShadow(color: Color(0x66087F6D), spreadRadius: 3),
];

/// Dropdowns hide their arrow and checkmarks and mark the choice by row style.
class PlainDropdownExample extends StatefulWidget {
  /// Creates the dropdowns without indicators example.
  const PlainDropdownExample({super.key});
  @override
  State<PlainDropdownExample> createState() => _PlainDropdownExampleState();
}

class _PlainDropdownExampleState extends State<PlainDropdownExample> {
  String _sort = 'Newest';
  String? _status = 'Active';

  @override
  Widget build(BuildContext context) => DefaultTextStyle(
    style: const TextStyle(
      color: _ink,
      fontSize: 14,
      height: 1.4,
      fontFamily: 'Arial',
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        DropdownButton<String>(
          style: _dropdown(),
          semanticLabel: 'Sort by',
          // No trailing arrow and no checkmarks in the open menu.
          hideIndicators: true,
          value: _sort,
          items: const <DropdownMenuItem<String>>[
            DropdownMenuItem<String>(value: 'Newest', child: Text('Newest')),
            DropdownMenuItem<String>(value: 'Oldest', child: Text('Oldest')),
            DropdownMenuItem<String>(value: 'Name', child: Text('Name')),
          ],
          onChanged: (String? value) {
            if (value != null) setState(() => _sort = value);
          },
        ),
        const SizedBox(height: 12),
        DropdownMenu<String>(
          style: _dropdown(),
          semanticLabel: 'Status',
          selectOnly: true,
          hideIndicators: true,
          initialSelection: _status,
          dropdownMenuEntries: const <DropdownMenuEntry<String>>[
            DropdownMenuEntry<String>(value: 'Active', label: 'Active'),
            DropdownMenuEntry<String>(value: 'Paused', label: 'Paused'),
            DropdownMenuEntry<String>(value: 'Archived', label: 'Archived'),
          ],
          onSelected: (String? value) => setState(() => _status = value),
        ),
        const SizedBox(height: 12),
        Text('Sort: $_sort, status: ${_status ?? 'none'}'),
      ],
    ),
  );
}

DropdownStyle _dropdown() => DropdownStyle(
  buttonStyle: _button().copyWith(
    alignment: AlignmentDirectional.centerStart,
    decoration: StateProperty<Decoration?>.resolveWith(_dropdownSurface),
  ),
  menuStyle: _menuPanel(),
  itemStyle: _menuItem(),
  textStyle: const StateProperty<TextStyle?>.all(
    TextStyle(color: _ink, fontSize: 14),
  ),
  hintStyle: const StateProperty<TextStyle?>.all(
    TextStyle(color: _muted, fontSize: 14),
  ),
);

ButtonStyle _button() => ButtonStyle(
  decoration: const StateProperty<Decoration?>.resolveWith(_surface),
  padding: const StateProperty<EdgeInsetsGeometry?>.all(
    EdgeInsets.symmetric(horizontal: 18, vertical: 13),
  ),
  textStyle: StateProperty<TextStyle?>.resolveWith(
    (InteractionState state) => TextStyle(
      color: state.isDisabled ? _muted : _ink,
      fontSize: 14,
      fontWeight: FontWeight.w600,
    ),
  ),
  spacing: 9,
);

MenuStyle _menuPanel() => MenuStyle(
  decoration: BoxDecoration(
    color: const Color(0xFFFFFFFF),
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: _line),
    boxShadow: const <BoxShadow>[
      BoxShadow(color: Color(0x18142C2A), blurRadius: 24, offset: Offset(0, 8)),
    ],
  ),
  padding: const EdgeInsets.all(6),
  minimumSize: const Size(180, 0),
  maximumSize: const Size(360, 280),
  matchAnchorWidth: true,
  edgePadding: const EdgeInsets.all(12),
  offset: const Offset(0, 6),
  clipBehavior: Clip.antiAlias,
);

// Without a checkmark, the chosen row shows its state through fill and text.
ButtonStyle _menuItem() => _button().copyWith(
  decoration: StateProperty<Decoration?>.resolveWith(
    (InteractionState state) => BoxDecoration(
      color: state.isFocused || state.isPressed
          ? const Color(0xFFD5EAE0)
          : state.isSelected
          ? const Color(0xFFE4F1E7)
          : state.isHovered
          ? const Color(0xFFF0F5F0)
          : const Color(0x00000000),
      borderRadius: BorderRadius.circular(8),
    ),
  ),
  textStyle: StateProperty<TextStyle?>.resolveWith(
    (InteractionState state) => TextStyle(
      color: state.isSelected ? _accent : _ink,
      fontSize: 14,
      fontWeight: state.isSelected ? FontWeight.w700 : FontWeight.w500,
    ),
  ),
  padding: const StateProperty<EdgeInsetsGeometry?>.all(
    EdgeInsets.symmetric(horizontal: 12, vertical: 10),
  ),
  alignment: AlignmentDirectional.centerStart,
);

Decoration _dropdownSurface(InteractionState state) {
  final bool active = state.isFocused || state.isSelected;
  return BoxDecoration(
    color: state.isDisabled
        ? const Color(0xFFE3EAE4)
        : state.isPressed
        ? const Color(0xFFD5EAE0)
        : active
        ? const Color(0xFFE4F1E7)
        : state.isHovered
        ? const Color(0xFFF0F5F0)
        : const Color(0xFFFFFFFF),
    borderRadius: BorderRadius.circular(12),
    border: Border.all(
      color: state.isDisabled
          ? _line
          : active
          ? _accent
          : state.isHovered
          ? _muted
          : _line,
      width: 2,
    ),
  );
}

Decoration _surface(InteractionState state) => BoxDecoration(
  color: state.isDisabled
      ? const Color(0xFFE3EAE4)
      : state.isPressed
      ? const Color(0xFFD5EAE0)
      : state.isHovered
      ? const Color(0xFFE9F2EB)
      : const Color(0xFFFFFFFF),
  borderRadius: BorderRadius.circular(12),
  // A constant border width keeps content still; focus adds a ring.
  border: Border.all(color: state.isFocused ? _accent : _line),
  boxShadow: state.isFocused ? _focusRing : null,
);
