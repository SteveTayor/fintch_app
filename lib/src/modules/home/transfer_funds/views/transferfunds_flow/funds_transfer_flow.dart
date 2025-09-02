import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/theme/app_colors.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../authentication/biometrci/provider/biometric_service.dart";
import "../../../home/providers/home_provider.dart";
import "components/account_list_screen.dart";
import "components/account_number_input.dart";
import "components/bank_list_item.dart";
import "provider/funds_trransfer_flow.dart";

class TransferFlowScreen extends ConsumerWidget {
  static const routeName = "/transfer_flow";
  const TransferFlowScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // WATCH the provider itself so that .notifyListeners() triggers rebuilds
    final provider = ref.watch(transferFlowProvider);
    // READ the notifier when you want to call methods imperatively
    final notifier = ref.read(transferFlowProvider.notifier);

    return InactivityWrapper(
      child: Scaffold(
        appBar: AppBar(
          leading: AppBarBackButton(
            onBackPressed: () {
              if (provider.currentStep > 0) {
                notifier.previousStep();
              } else {
                Navigator.pop(context);
              }
            },
          ),
          centerTitle: true,
          title: const Text(
            "FUNDS TRANSFER",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(10),
            child: Divider(),
          ),
        ),
        body: _buildCurrentStep(provider, notifier, ref),
      ),
    );
  }

  Widget _buildCurrentStep(
    TransferFlowProvider provider,
    TransferFlowProvider notifier,
    WidgetRef ref,
  ) {
    // Initialize flow once
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!provider.isInitialized) {
        notifier.initializeFlow();
        // notifier.clearRecentBeneficiaries();
        provider.isInitialized = true;
      }
      ref.read(biometricServiceProvider).stopAuthentication();
    });

    switch (provider.currentStep) {
      case 0:
        return _buildAccountSelectionStep(provider, notifier, ref);
      case 1:
        return _buildRecipientSelectionStep(provider, notifier);
      case 2:
        return _buildBankSelectionStep(provider, notifier);
      default:
        return const SizedBox();
    }
  }

  // STEP 0: Select your own wallet account
  Widget _buildAccountSelectionStep(
    TransferFlowProvider provider,
    TransferFlowProvider notifier,
    WidgetRef ref,
  ) {
    final walletAccountNumber =
        ref.read(homeProvider).wallet?.data?.wallet.walletIdAccountNumber ?? "";

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Enter bank account details",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.all(16),
          child: Align(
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
        ),

        // The tappable “dropdown”
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
                      "Select option",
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
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
                          notifier
                              .selectAccountFromDropdown(walletAccountNumber);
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
        ),
      ],
    );
  }

  Widget _buildRecipientSelectionStep(
    TransferFlowProvider provider,
    TransferFlowProvider notifier,
  ) {
    final recent = provider.recentBeneficiaries;
    final saved = provider.savedBeneficiaries;

    return Column(
      children: [
        // Section header from the image
        const Padding(
          padding: EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Enter bank account details",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
          ),
        ),

        // Account number input field
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: AccountNumberInput(),
        ),
        // Wrap TabBar and TabBarView in DefaultTabController
        Expanded(
          child: DefaultTabController(
            length: 2, // Two tabs: Recent and Beneficiaries
            initialIndex: provider.currentTab, // Preserve current tab state
            child: Column(
              children: [
                // TabBar with styling
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: const Color(0xFFF7F7FC),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TabBar(
                          isScrollable: true,
                          tabAlignment: TabAlignment.start,
                          indicatorColor: AppColors.primary,
                          labelColor: AppColors.primary,
                          unselectedLabelColor: Colors.grey,
                          dividerColor: Colors.transparent,
                          onTap: notifier.switchTab,
                          tabs: const [
                            Tab(
                              text: "Recents",
                            ),
                            Tab(text: "Beneficiaries"),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 16),
                          child: IconButton(
                            icon: const Icon(Icons.search, color: Colors.grey),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Tab content with TabBarView
                Expanded(
                  child: TabBarView(
                    children: [
                      // Recent tab
                      if (recent.isNotEmpty) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: const Color(0xFFF7F7FC),
                            ),
                            child: ListView.builder(
                              padding: const EdgeInsets.only(bottom: 80),
                              shrinkWrap: true,
                              itemCount: recent.length,
                              itemBuilder: (context, i) => AccountListItem(
                                account: recent[i],
                                bankLogoUrl: notifier.getBankLogoFromName(
                                  recent[i].bank ?? "",
                                ), // Get logo from bank name
                                onTap: () {
                                  notifier.accountNumber =
                                      recent[i].account.number;
                                  notifier.beneficiaryAccount = recent[i];

                                  if (recent[i].bank.toLowerCase() != "vfd") {
                                    // this sets selectedBank and selectedBankCode

                                    notifier.selectBank(recent[i].bank);
                                  } else {
                                    notifier.selectedBank =
                                        ""; // force it to be treated as intra
                                    notifier.selectedBankCode = "";
                                  }
                                  notifier.getBeneficiaryDetails();
                                },
                              ),
                            ),
                          ),
                        )
                      ] else ...[
                        const Center(
                          child: Text(
                            "No recent account available.",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ],
                      // Beneficiaries tab
                      if (saved.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: const Color(0xFFF7F7FC),
                            ),
                            child: ListView.builder(
                              padding: const EdgeInsets.only(bottom: 80),
                              shrinkWrap: true,
                              itemCount: saved.length,
                              itemBuilder: (context, i) => AccountListItem(
                                account: saved[i],
                                bankLogoUrl: notifier.getBankLogoFromName(
                                  saved[i].bank ?? "",
                                ), // Get logo from bank name

                                onTap: () {
                                  notifier.accountNumber =
                                      saved[i].account.number;
                                  notifier.beneficiaryAccount = saved[i];
                                  if (saved[i].bank.toLowerCase() != "vfd") {
                                    // this sets selectedBank and selectedBankCode

                                    notifier.selectBank(saved[i].bank);
                                  } else {
                                    notifier.selectedBank =
                                        ""; // force it to be treated as intra
                                    notifier.selectedBankCode = "";
                                  }

                                  notifier.getBeneficiaryDetails();
                                },
                              ),
                            ),
                          ),
                        )
                      else
                        const Center(
                          child: Text(
                            "No saved beneficiaries available.",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // // STEP 1: Pick a recent or saved beneficiary
  // Widget _buildRecipientSelectionStep(
  //   TransferFlowProvider provider,
  //   TransferFlowProvider notifier,
  // ) {
  //   final recent = provider.recentBeneficiaries;
  //   final saved = provider.savedBeneficiaries;

  //   return Column(
  //     children: [
  //       const Padding(
  //         padding: EdgeInsets.all(16),
  //         child: Align(
  //           alignment: Alignment.centerLeft,
  //           child: Text("Enter account number*",
  //               style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
  //         ),
  //       ),
  //       if (provider.currentTab == 0 && recent.isNotEmpty)
  //         Expanded(
  //           child: ListView.builder(
  //             itemCount: recent.length,
  //             itemBuilder: (context, i) => AccountListItem(
  //               account: recent[i],
  //               onTap: () {
  //                 notifier.accountNumber = recent[i].account.number;
  //                 notifier.beneficiaryAccount = recent[i];
  //                 notifier.nextStep();
  //               },
  //             ),
  //           ),
  //         ),
  //       if (provider.currentTab == 1 && saved.isNotEmpty)
  //         Expanded(
  //           child: ListView.builder(
  //             itemCount: saved.length,
  //             itemBuilder: (context, i) => AccountListItem(
  //               account: saved[i],
  //               onTap: () {
  //                 notifier.accountNumber = saved[i].account.number;
  //                 notifier.beneficiaryAccount = saved[i];
  //                 notifier.nextStep();
  //               },
  //             ),
  //           ),
  //         ),
  //       if ((provider.currentTab == 0 && recent.isEmpty) ||
  //           (provider.currentTab == 1 && saved.isEmpty))
  //         const Expanded(
  //           child: Center(
  //             child: Text("No recent or saved beneficiaries available.",
  //                 style: TextStyle(color: Colors.grey)),
  //           ),
  //         ),
  //     ],
  //   );
  // }

  // STEP 2: Choose a bank from the searchable list
  Widget _buildBankSelectionStep(
    TransferFlowProvider provider,
    TransferFlowProvider notifier,
  ) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Select Bank*",
              style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: AppTextField(
            controller: provider.searchCtrl,
            hintText: "Search banks...",
            suffixIcon: const Icon(Icons.search),
            // typing in the search box should rebuild the list
            onChanged: (value) => notifier.onBankChanged(value ?? ""),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.builder(
            itemCount: provider.filteredBanks.length,
            itemBuilder: (ctx, i) => BankListItem(
              bankName: provider.filteredBanks[i],
              onTap: () {
                notifier.selectBank(provider.filteredBanks[i]);
                notifier.getBeneficiaryDetails();
              },
            ),
          ),
        ),
      ],
    );
  }
}
