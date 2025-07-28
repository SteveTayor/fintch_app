import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/utils/pop_scope_manager.dart";
import "../../account_type/views/components/profile_setup_page_indicator.dart";
import "../providers/business_details_provider.dart";
import "components/business_address_text_field.dart";
import "components/business_city_dropdown.dart";
import "components/business_duration_dropdown.dart";
import "components/business_name_text_field.dart";
import "components/business_save_and_continue_button.dart";
import "components/business_state_dropdown.dart";
import "components/business_type_dropdown.dart";
import "components/country_text_field.dart";
import "components/establishment_text_field.dart";
import "components/industry_type_dropdown.dart";
import "components/is_registered_bool_field.dart";
import "components/is_sharia_com_bool_field.dart";
import "components/is_women_led_bool_field.dart";
import "components/mamert_text_field.dart";
import "components/monthly_expenses_text_field.dart";
import "components/monthly_sales_text_field.dart";
import "components/number_of_outlets_text_field.dart";
import "components/owned_or_rented_dropdown.dart";
import "components/position_in_org_text_field.dart";
import "components/rc_number_text_field.dart";
import "components/sales_method_dropdown.dart";
import "components/share_in_org_text_field.dart";
import "components/tin_text_field.dart";
import "components/total_employees_text_field.dart";
import "components/when_did_you_move_text_field.dart";

class BusinessDetailsScreen extends ConsumerWidget {
  static const routeName = "/business_details";
  const BusinessDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(businessDetailsProvider);
    final canPop = ref.watch(popScopeProvider);
    final onPop = ref.read(popScopeProvider.notifier).onPopInvokedWithResult;
    bool shouldUpdate = provider.shouldUpdate;

    return InactivityWrapper(
      child: AppScaffold(
        canPop: shouldUpdate || canPop,
        onPopInvokedWithResult: shouldUpdate ? null : onPop,
        appBar: ProfileSetupAppBar(
          leading: shouldUpdate
              ? const AppBarBackButton(alignment: Alignment.topLeft)
              : const SizedBox.shrink(),
          index: 2,
          extraWidget: const ProfileSetupPageIndicator(2),
          text: "Business Details",
          description:
              "Industry regulation requires us to collect this information to "
              "verify your identity.",
        ),
        body: Form(
          key: provider.formKey,
          child: const SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BusinessNameTextField(),
                BusinessTypeDropdown(),
                PositionInOrgTextField(),
                ShareInOrgTextField(),
                RcNumberTextField(),
                EstablishmentTextField(),
                BusinessAddressTextField(),
                CountryTextField(),
                BusinessStateDropdown(),
                BusinessCityDropdown(),
                OwnedOrRentedDropdown(),
                NumberOfOutletsTextField(),
                TotalEmployeesTextField(),
                SalesMethodDropdown(),
                IndustryTypeDropdown(),
                MonthlySalesTextField(),
                MonthlyExpensesTextField(),
                BusinessDurationDropdown(),
                IsWomenLedBoolField(),
                IsShariaComBoolField(),
                TinTextField(),
                IsRegisteredBoolField(),
                MamertTextField(),
                WhenDidYouMoveTextField(),
                BusinessSaveAndContinueButton(),
                SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
