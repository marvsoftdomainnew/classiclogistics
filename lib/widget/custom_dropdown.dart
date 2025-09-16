// import 'package:classic_logistics/constants/app_colors.dart';
// import 'package:flutter/material.dart';

// class CustomDropdown extends StatefulWidget {
//   final String label;
//   final String? value;
//   final Map<String, String> items;
//   final void Function(String?) onChanged;

//   const CustomDropdown({
//     super.key,
//     required this.label,
//     required this.value,
//     required this.items,
//     required this.onChanged,
//   });

//   @override
//   State<CustomDropdown> createState() => _CustomDropdownState();
// }

// class _CustomDropdownState extends State<CustomDropdown> {
//   final LayerLink _layerLink = LayerLink();
//   OverlayEntry? _overlayEntry;
//   bool _isOpen = false;

//   void _toggleDropdown() {
//     if (_isOpen) {
//       _overlayEntry?.remove();
//       _overlayEntry = null;
//     } else {
//       _overlayEntry = _createOverlay();
//       Overlay.of(context).insert(_overlayEntry!);
//     }
//     setState(() => _isOpen = !_isOpen);
//   }

//   OverlayEntry _createOverlay() {
//     RenderBox renderBox = context.findRenderObject() as RenderBox;
//     Size size = renderBox.size;
//     Offset offset = renderBox.localToGlobal(Offset.zero);

//     return OverlayEntry(
//       builder: (context) => Positioned(
//         width: size.width,
//         left: offset.dx,
//         top: offset.dy + size.height + 5,
//         child: CompositedTransformFollower(
//           link: _layerLink,
//           showWhenUnlinked: false,
//           offset: Offset(0, size.height + 5),
//           child: Material(
//             elevation: 4,
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: widget.items.entries.map((e) {
//                 return InkWell(
//                   onTap: () {
//                     widget.onChanged(e.key);
//                     _toggleDropdown();
//                   },
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//                     child: Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text(
//                         e.value,
//                         style: const TextStyle(fontSize: 15),
//                       ),
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _overlayEntry?.remove();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CompositedTransformTarget(
//       link: _layerLink,
//       child: GestureDetector(
//         onTap: _toggleDropdown,
//         child: InputDecorator(

//           decoration: InputDecoration(
//             labelText: widget.label,
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             suffixIcon: Icon(
//               _isOpen ? Icons.arrow_drop_up : Icons.arrow_drop_down,
//               color: Colors.black54,
//             ),
//             filled: true,
//             fillColor: AppColors.white,
//           ),
//           child: Text(
//             widget.items[widget.value] ?? 'Select ${widget.label}',
//             style: const TextStyle(fontSize: 15, color: Colors.black87),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:classic_logistics/constants/app_colors.dart';

class CustomDropdown extends StatefulWidget {
  final String label;
  final String? value;
  final List<DropdownItem> items;
  final void Function(String?) onChanged;
  final String? Function(String?)? validator;
  final Widget? prefixIcon; // 👈 NEW

  const CustomDropdown({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.validator,
    this.prefixIcon, // 👈 NEW
  });

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class DropdownItem {
  final String key;
  final String value;

  DropdownItem({required this.key, required this.value});
}

class _CustomDropdownState extends State<CustomDropdown> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;

  final GlobalKey _fieldKey = GlobalKey();

  void _toggleDropdown() {
    if (_isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    _overlayEntry = _createOverlay();
    Overlay.of(context).insert(_overlayEntry!);
    setState(() => _isOpen = true);
  }

  void _closeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    setState(() => _isOpen = false);
  }

  OverlayEntry _createOverlay() {
    RenderBox renderBox =
        _fieldKey.currentContext!.findRenderObject() as RenderBox;
    Size size = renderBox.size;
    Offset offset = renderBox.localToGlobal(Offset.zero);

    return OverlayEntry(
      builder: (context) => GestureDetector(
        onTap: _closeDropdown,
        behavior: HitTestBehavior.translucent,
        child: Stack(
          children: [
            Positioned(
              left: offset.dx,
              top: offset.dy + size.height + 5,
              width: size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, size.height + 5),
                child: Material(
                  elevation: 4,
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  child: ListView(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    children: widget.items.map((item) {
                      return InkWell(
                        onTap: () {
                          widget.onChanged(item.key);
                          _closeDropdown();
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                          child: Text(
                            item.value,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final selectedText = widget.items
            .firstWhere(
              (item) => item.key == widget.value,
              orElse: () => DropdownItem(key: '', value: ''),
            )
            .value ??
        'Select ${widget.label}';

    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        onTap: _toggleDropdown,
        child: Container(
          key: _fieldKey,
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: widget.label,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              prefixIcon: widget.prefixIcon,
              suffixIcon: Icon(
                _isOpen ? Icons.arrow_drop_up : Icons.arrow_drop_down,
                color: Colors.black54,
              ),
              filled: true,
              // fillColor: AppColors.white,
            ),
            child: Text(
              selectedText.isEmpty ? 'Select ${widget.label}' : selectedText,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }
}
