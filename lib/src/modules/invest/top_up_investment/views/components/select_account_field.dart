import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../home/home/providers/home_provider.dart";
import "../../provider/top_up_investment_provider.dart";

class SelectAccountField extends ConsumerWidget {
  const SelectAccountField({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(topUpInvestmentProvider.notifier);
    final provider = ref.watch(topUpInvestmentProvider);
    final walletAccountNumber =
        ref.read(homeProvider).wallet.data?.wallet.walletIdAccountNumber ?? "";

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Text(
                  "Select Your Account",
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
                ),
                Text(
                  "*",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
          // The tappable “dropdown”
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: InkWell(
              onTap: notifier.toggleAccountExpansion,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFD9DBE9)),
                  color: const Color(0xFFD9DBE9).withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        provider.selectedAccount ?? "Select option",
                        style: TextStyle(
                          color: walletAccountNumber.isNotEmpty
                              ? Colors.black
                              : Colors.grey.shade600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: provider.isAccountExpanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: const Icon(Icons.keyboard_arrow_down),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // EXPANDABLE LIST — now visible when isAccountExpanded == true
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: Visibility(
              visible: provider.isAccountExpanded,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                // margin: const EdgeInsets.only(top: 8),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: walletAccountNumber.isNotEmpty
                      ? InkWell(
                          onTap: () {
                            notifier.setSelectedAccount(walletAccountNumber);
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  // width: 32,
                                  height: 32,
                                  decoration: const BoxDecoration(
                                    // color: Colors.blue,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Row(
                                    children: [
                                      SizedBox(width: 16),
                                      Icon(
                                        Icons.account_balance,
                                        color: AppColors.primary,
                                      ),
                                      SizedBox(width: 16),
                                      Text(
                                        "VFD",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Row(
                                  // crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      walletAccountNumber,
                                      style: const TextStyle(
                                        color: Colors.black,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    const Icon(
                                      Icons.copy,
                                      size: 20,
                                      color: AppColors.primary,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                      : const Padding(
                          padding: EdgeInsets.all(16),
                          child: Text(
                            "No accounts available",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
