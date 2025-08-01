import "package:flutter/material.dart";
import "../../../../../../configs/theme/app_colors.dart";
import "../../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../../services/api/models/transfer/get_beneficiary_account_response.dart";

class AccountListItem extends StatelessWidget {
  final BeneficiaryAccount account;
  final VoidCallback onTap;
  final String? bankLogoUrl; // Add this parameter

  const AccountListItem({
    required this.account,
    required this.onTap,
    super.key,
    this.bankLogoUrl, // Add this parameter
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              // Bank logo on the left
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                ),
                child: bankLogoUrl != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(50),
                        child: Image.network(
                          bankLogoUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(
                              Icons.account_balance,
                              color: Colors.grey,
                            );
                          },
                        ),
                      )
                    : const Icon(
                        Icons.account_balance,
                        color: Colors.grey,
                        size: 20,
                      ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      // 'agshjgujwah8oqiwheoihjqidbwqkjbdjhbadsjhbjsabhjabsvbdjabdjhb',

                      account.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          account.account.number,
                          style: const TextStyle(
                            color: Color(0xFF4E4B66),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(width: 4),
                        Container(
                          height: 12,
                          width: 1,
                          color: const Color(0xFF4E4B66),
                          margin: const EdgeInsets.symmetric(vertical: 2),
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            // 'agshjgujwah8oqiwheoihjqidbwqkjbdjhbadsjhbjsabhjabsvbdjabdjhb',
                            account.bank.capitalizeFirstLetter,
                            style: const TextStyle(
                              color: Color(0xFF4E4B66),
                              fontSize: 14,
                            ),
                            softWrap: true,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              // User avatar on the right
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _getAccountColor(account.name),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    account.name.isNotEmpty
                        ? account.name.substring(0, 1).toUpperCase()
                        : "?",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getAccountColor(String accountName) {
    int colorIndex = accountName.isNotEmpty ? accountName.codeUnitAt(0) % 5 : 0;
    switch (colorIndex) {
      case 0:
        return Colors.orange;
      case 1:
        return Colors.blue;
      case 2:
        return Colors.purple;
      case 3:
        return Colors.green;
      case 4:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
