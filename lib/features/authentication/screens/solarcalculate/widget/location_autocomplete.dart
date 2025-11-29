// lib/widgets/location_autocomplete.dart
import 'package:flutter/material.dart';

class LocationAutocomplete extends StatelessWidget {
  final List<Map<String,dynamic>> cityData;
  final Map<String, Map<String,dynamic>> cityLookup;
  final TextEditingController controller;
  final bool useCityDefaults;
  final ValueChanged<String> onSelected;

  const LocationAutocomplete({
    Key? key,
    required this.cityData,
    required this.cityLookup,
    required this.controller,
    required this.useCityDefaults,
    required this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    return Autocomplete<String>(
      optionsBuilder: (txt) {
        final q = txt.text.trim().toLowerCase();
        if (q.isEmpty) return const Iterable<String>.empty();
        return cityData.map((e) => e['city'] as String).where((c) => c.toLowerCase().startsWith(q)).take(8);
      },
      onSelected: (sel) {
        controller.text = sel;
        onSelected(sel);
      },
      fieldViewBuilder: (context, textController, focusNode, onSubmit) {
        textController.addListener(() => controller.text = textController.text);
        return TextFormField(
          controller: textController,
          focusNode: focusNode,
          decoration: InputDecoration(
            hintText: 'e.g., Bangalore',
            contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: primary.withOpacity(0.9), width: 1.8), borderRadius: BorderRadius.circular(8)),
            focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: primary, width: 2), borderRadius: BorderRadius.circular(8)),
            filled: true,
            fillColor: Colors.white,
          ),
        );
      },
      optionsViewBuilder: (context, onSelectedCallback, options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 10,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: MediaQuery.of(context).size.width * 0.85,
              constraints: BoxConstraints(maxHeight: 260),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: ListView.separated(
                padding: EdgeInsets.all(8),
                shrinkWrap: true,
                itemCount: options.length,
                separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey[200]),
                itemBuilder: (context, i) {
                  final opt = options.elementAt(i);
                  final key = opt.toLowerCase();
                  final meta = cityLookup.containsKey(key) ? cityLookup[key] : null;
                  return InkWell(
                    onTap: () => onSelectedCallback(opt),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                      child: Row(
                        children: [
                          Expanded(child: Text(opt, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: primary))),
                          if (meta != null) Text('${meta['state']}', style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
