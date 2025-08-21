import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../provider/wallet_transaction_provider.dart";
import "updated/updated_provider.dart";

class WalletHistoryAppBar extends ConsumerWidget
    implements PreferredSizeWidget {
  const WalletHistoryAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(updatedTransactionHistoryNotifier);
    final notifier = ref.read(updatedTransactionHistoryNotifier.notifier);

    return AppBar(
      leading: const AppBarBackButton(),
      centerTitle: true,
      title: const Text(
        "Transactions History",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(100),
        child: Column(
          children: [
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: AppTextField(
                      controller: notifier.searchController,
                      contentPadding: const EdgeInsets.all(12),
                      hintText: "Search transactions...",
                      filled: true,
                      fillColor: const Color(0xFFD9DBE9).withValues(alpha: .5),
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: vm.searchTerm.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear),
                              onPressed: notifier.onClearSearch,
                            )
                          : null,
                      onChanged: notifier.onSearchChanged,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.tune_sharp),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: IconButton(
            onPressed: notifier.onSupportPressed,
            icon: AppSvgImage(
              AppAssets.supportIcon,
              color: AppColors.black,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 100);
}
