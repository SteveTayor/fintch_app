import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../account_type/views/components/profile_setup_page_indicator.dart";
import "../providers/personal_info_provider.dart";
import "components/address_text_field.dart";
import "components/bvn_text_field.dart";
import "components/city_dropdown.dart";
import "components/country_text_field.dart";
import "components/date_of_birth_text_field.dart";
import "components/educational_level_dropdown.dart";
import "components/first_name_text_field.dart";
import "components/gender_text_field.dart";
import "components/how_did_you_hear_answer.dart";
import "components/how_did_you_hear_dropdown.dart";
import "components/last_name_text_field.dart";
import "components/marital_status_dropdown.dart";
import "components/nin_text_field.dart";
import "components/number_of_dependants_text_field.dart";
import "components/personal_info_email_text_field.dart";
import "components/personal_info_phone_text_field.dart";
import "components/residential_address_dropdown.dart";
import "components/save_and_continue_button.dart";
import "components/state_dropdown.dart";
import "components/title_dropdown.dart";
import "components/traddeLenda_partners.dart";
import "components/when_did_you_move_dropdown.dart";

class PersonalInfoScreen extends ConsumerWidget {
  static const routeName = "/personal_info";
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);
    final prov = ref.watch(personalInfoProvider);

    bool shouldUpdate = provider.shouldUpdate;

    return InactivityWrapper(
      child: AppScaffold(
        appBar: const ProfileSetupAppBar(
          index: 2,
          extraWidget: ProfileSetupPageIndicator(2),
          text: "Personal Info",
          description: "Industry regulation requires us to collect this "
              "information to verify your identity.",
        ),
        body: Form(
          key: provider.formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const TitleDropdown(),
                const FirstNameTextField(),
                const LastNameTextField(),
                const PersonalInfoEmailTextField(),
                const PersonalInfoPhoneTextField(),
                const GenderTextField(),
                const BvnTextField(),
                const NinTextField(),
                const DateOfBirthTextField(),
                const AddressTextField(),
                const CountryTextField(),
                const StateDropdown(),
                const CityDropdown(),
                if (!shouldUpdate) const ResidentialAddressDropdown(),
                const WhenDidYouMoveDropdown(),
                const MaritalStatusDropdown(),
                const EducationalLevelDropdown(),
                const NumberOfDependantsTextField(),
                if (!shouldUpdate) const HowDidYouHearDropdown(),
                if (!shouldUpdate && !prov.showPartnersDropdown)
                  const HowDidYouHearAnswer(),
                if (!shouldUpdate && prov.showPartnersDropdown)
                  const TradeLendaPartnersDropdown(),
                const SaveAndContinueButton(),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
