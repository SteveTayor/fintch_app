import "package:flutter/material.dart";

import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/components/bottom_sheet_scroll_pin.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";

class SelectBankBottomSheet extends StatefulWidget {
  const SelectBankBottomSheet({
    required this.height,
    required this.banks,
    super.key,
  });

  final double height;
  final List<String> banks;

  @override
  State<SelectBankBottomSheet> createState() => _SelectBankBottomSheetState();
}

class _SelectBankBottomSheetState extends State<SelectBankBottomSheet> {
  final controller = TextEditingController();
  List<String> filtered = [];

  @override
  void initState() {
    super.initState();
    filtered = widget.banks;
  }

  void onChanged(String? query) {
    if (query == null || query.isEmpty) {
      setState(() => filtered = widget.banks);
      return;
    }
    setState(() {
      filtered = widget.banks
          .where((bank) => bank.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(90),
        child: Column(
          children: [
            const BottomSheetScrollPin(),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: AppTextField(
                hintText: "Search",
                onChanged: onChanged,
                controller: controller,
              ),
            ),
          ],
        ),
      ),
      body: SizedBox(
        height: widget.height,
        child: SingleChildScrollView(
          child: Column(
            children: [
              for (int i = 0; i < filtered.length; i++)
                ListTile(
                  title: Text(filtered[i]),
                  onTap: () => navigator.pop(filtered[i]),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
