import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/async_value/app_empty_state.dart";
import "../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_outlined_button.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../services/api/models/loan/loan_record_model.dart";
import "../../../invest/payment_summary/views/components/summary_key_value.dart";
import "../providers/loan_detail_data.dart";
import "../providers/loan_detail_provider.dart";
import "components/loan_detail_item_widget.dart";
import "components/loan_detail_row.dart";
import "components/loan_detail_section.dart";
import "components/loan_status_section.dart";
import "components/more_actions.dart";

class LoanDetailScreen extends ConsumerStatefulWidget {
  static const routeName = "/loan_details";
  const LoanDetailScreen(this.record, {super.key});

  final LoanRecordModel record;

  @override
  ConsumerState<LoanDetailScreen> createState() => _LoanDetailsScreenState();
}

class _LoanDetailsScreenState extends ConsumerState<LoanDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(loanDetailProvider(widget.record.sId).notifier).getLoanDetail();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loanDetailProvider(widget.record.sId));
    final provider = ref.watch(loanDetailProvider(widget.record.sId).notifier);

    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: Center(child: const AppBarText("Loan Detail")),
      ),
      bottomNavigationBar: AppFutureBuilder(
        state: state,
        onError: (_, __) => const SizedBox.shrink(),
        loading: const SizedBox.shrink(),
        empty: const SizedBox.shrink(),
        onData: (record) => SizedBox(
          child: record?.status != "pending_disburse"
              ? null
              : BottomNavForButtons(
                  child: AppOutlinedButton(
                    text: "View offer letter",
                    onPressed: () => provider.onViewOfferLetter(record!),
                  ),
                ),
        ),
      ),
      body: AppFutureBuilder(
        state: state,
        loading: const Center(child: CircularProgressIndicator()),
        onRefreshOrTryAgain: provider.getLoanDetail,
        empty: AppEmptyState(
          explanation: "This shouldn't have happened, please refresh",
          onRefresh: provider.getLoanDetail,
        ),
        onData: (record) => Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(32, 12, 32, 12),
                      child: Column(
                        spacing: 8,
                        children: [
                          Center(
                            child: Container(
                              width: 209,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Color(0xFFD9DBE9),
                                  width: 1,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    record?.approvalStatus == 'approved'
                                        ? AppSvgImage(AppAssets.loanApprovedBox)
                                        : record?.approvalStatus == 'pending'
                                            ? AppSvgImage(
                                                AppAssets.loanPendingBox)
                                            : record?.approvalStatus == 'paid'
                                                ? AppSvgImage(
                                                    AppAssets.loanPaidBox)
                                                : AppSvgImage(
                                                    AppAssets.loanPendingBox),
                                    const SizedBox(height: 8),
                                    const Text("Loan Application",
                                        style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 4),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Text(
                            "On ${record?.createdAt.formatDateForUser ?? ""} at ${record?.createdAt.formatTimeForUser ?? ""}",
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                    LoanDetailSection(
                      children: [
                        // Amount (full width)
                        LoanDetailItem(
                          label: "Amount",
                          value: "₦${record!.amount.toMoneyFormat}",
                        ),

                        // Reason (full width)
                        LoanDetailItem(
                          label: "Reason",
                          value: record.reason,
                        ),

                        // Loan Tenor and Interest (side by side)
                        LoanDetailRow(
                          items: [
                            LoanDetailItemData(
                              label: "Loan Tenor",
                              value: record.loanTenor,
                            ),
                            LoanDetailItemData(
                              label: "Interest",
                              value: "${record.interest}%",
                            ),
                          ],
                        ),

                        LoanStatusSection(
                          status: _getStatusDisplayText(record.approvalStatus),
                          statusColor: _getStatusColor(record.approvalStatus),
                          showCheckIcon: record.approvalStatus == 'paid',
                        ),

                        // LoanDetailItem(
                        //   label: "Loan Type",
                        //   value: record.loanType,
                        // ),

                        // Date information (side by side if both available)
                        if (record.dateOfApproval != null &&
                            record.paybackDate != null)
                          LoanDetailRow(
                            items: [
                              LoanDetailItemData(
                                label: "Date of Approval",
                                value:
                                    record.dateOfApproval?.formatDateForUser ??
                                        "Not available",
                              ),
                              LoanDetailItemData(
                                  label: "Date of Disbursement",
                                  value: record.status != "pending_disburse"
                                      ? record.updatedAt?.formatDateForUser
                                      : "pending disbursement" as dynamic),
                            ],
                          )
                        else ...[
                          if (record.dateOfApproval != null)
                            LoanDetailItem(
                              label: "Date of Approval",
                              value: record.dateOfApproval?.formatDateForUser ??
                                  "Not available",
                            ),
                          if (record.paybackDate != null)
                            LoanDetailItem(
                              label: "Date of Disbursement",
                              value: record.paybackDate?.formatDateForUser ??
                                  "Not available",
                            ),
                        ],

                        // Additional information
                        if (widget.record.underwriterReason != null ||
                            record.underwriterNote != null)
                          LoanDetailItem(
                            label: "Underwriter Reason",
                            value: record.underwriterNote ?? "Not available",
                          ),

                        if (record.totalrepaymentAmount != null &&
                            record.approvalStatus != "rejected")
                          LoanDetailItem(
                            label: "Total Repayment Amount",
                            value:
                                "₦${record.totalrepaymentAmount?.toMoneyFormat}",
                            showDivider: true,
                          ),
                      ],
                    ),
                    // Status section

                    // Payback Dates section (if available)
                    if (record.repaymentScheduleDates != null &&
                        record.repaymentScheduleDates!.isNotEmpty)
                      PaybackDatesSection(
                        paybackDates: record.repaymentScheduleDates!
                            .map((e) => DateTime.parse(e.toString()))
                            .toList(),
                      ),
                    // else if (record.paybackDate != null)
                    //   // Fallback to single payback date if paybackDates list is not available
                    if (record.paybackDate != null)
                      PaybackDatesSection(
                        paybackDates: [record.paybackDate!],
                      ),

                    // Add these helper methods to your _LoanDetailsScreenState class:

                    // SummaryKeyValue("Reason", record.reason),
                    // SummaryKeyValue("Approval Status", record.approvalStatus),
                    // SummaryKeyValue("Tenure", record.loanTenor),
                    // SummaryKeyValue("Status", record.status),
                    // SummaryKeyValue("Amount", "₦${record.amount.toMoneyFormat}"),
                    // SummaryKeyValue("Loan Type", record.loanType),
                    // SummaryKeyValue("Interest", "${record.interest}%"),
                    // SummaryKeyValue(
                    //   "Date of Approval",
                    //   record.dateOfApproval?.formatDateForUser ?? "Not available",
                    // ),
                    // SummaryKeyValue(
                    //   "Pay Back Date",
                    //   record.paybackDate?.formatDateForUser ?? "Not available",
                    // ),
                    // SummaryKeyValue(
                    //   "Underwriter Reason",
                    //   widget.record.underwriterReason ??
                    //       record.underwriterNote ??
                    //       "Not available",
                    // ),
                    // SummaryKeyValue(
                    //   "Total Repayment Amount",
                    //   record.totalrepaymentAmount?.toMoneyFormat == null
                    //       ? "Not available"
                    //       : "₦${record.totalrepaymentAmount?.toMoneyFormat}",
                    // ),
                  ],
                ),
              ),
            ),
            // More Actions section
            if (record.approvalStatus == 'rejected' ||
                record.approvalStatus == 'pending' ||
                record.approvalStatus == 'declined')
              MoreActionsSection(
                actions: [
                  MoreActionItem(
                    title: "Report  transaction",
                    icon: Icons.report,
                    onTap: () => provider.onReportIssue(record),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  String _getStatusDisplayText(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return 'Approved';
      case 'pending':
        return 'Pending';
      case 'paid':
        return 'Paid';
      case 'declined':
      case 'rejected':
        return 'Declined';
      default:
        return status
            .replaceAll('_', ' ')
            .split(' ')
            .map((word) =>
                word[0].toUpperCase() + word.substring(1).toLowerCase())
            .join(' ');
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'approved':
        return Color(0xFF054B99);
      case 'pending':
        return Color(0xFFF4B740);
      case 'paid':
        return Color(0xFF06A77D);
      case 'declined':
      case 'rejected':
        return Color(0xFFED2E39);
      default:
        return Colors.grey;
    }
  }
}
