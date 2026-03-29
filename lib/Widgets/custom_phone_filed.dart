import 'package:country_currency_pickers/country.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../Controllers/home_controller.dart';
import '../Controllers/theme_controller.dart';
import '../const/client_constants.dart';
import '../const/colors.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';

class CustomPhoneTextField extends StatefulWidget {
  const CustomPhoneTextField({
    super.key,
    required this.onChangedFunc,
    required this.validationFunc,
    required this.onCodeSelected,
    required this.text,
    required this.textEditingController,
    this.initialValue = '+961',
    this.hint = '',
    required this.rowWidth,
    required this.textFieldWidth,
    this.globalKey,
  });

  final Function(String) onChangedFunc;
  final String? Function(String?) validationFunc;
  final Function(String) onCodeSelected;
  final String text;
  final String hint;
  final String initialValue;
  final double rowWidth;
  final double textFieldWidth;
  final TextEditingController textEditingController;
  final GlobalKey? globalKey;

  @override
  State<CustomPhoneTextField> createState() => _CustomPhoneTextFieldState();
}

class _CustomPhoneTextFieldState extends State<CustomPhoneTextField> {
  HomeController homeController=Get.find();
  late Country selectedCountry;
  String isoCodeToEmoji(String isoCode) {
    if (isoCode.length != 2) return '';
    return isoCode.toUpperCase().runes
        .map((r) => String.fromCharCode(r + 127397))
        .join();
  }

  @override
  void initState() {
    super.initState();
    selectedCountry = Countries.allCountries.firstWhere(
          (c) => c.phoneCode == widget.initialValue,
      orElse: () => Countries.allCountries.first,
    );
  }

  final ThemeController themeCtrl = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() => SizedBox(
      width: widget.rowWidth,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(widget.text),
          Row(
            children: [
              SizedBox(
                  width: 160,
                  child:DropdownSearch<Country>(
                    items: (filter, loadProps) {
                      if (filter.isEmpty) {
                        return Countries.allCountries;
                      }
                      return Countries.allCountries.where((c) {
                        final query = filter.toLowerCase();
                        return c.name!.toLowerCase().contains(query) ||
                            c.isoCode!.toLowerCase().contains(query) ||
                            c.phoneCode!.toLowerCase().contains(query);
                      }).toList();
                    },
                    selectedItem: selectedCountry,
                    itemAsString: (item) =>
                    "${isoCodeToEmoji(item.isoCode!)} ${item.isoCode} ${item.phoneCode}",
                    onChanged: (country) {
                      if (country != null) {
                        widget.onCodeSelected(country.phoneCode!);
                        setState(() => selectedCountry = country);
                      }
                    },
                    compareFn: (a, b) => a.isoCode == b.isoCode,
                    dropdownBuilder: (context, selectedItem) {
                      if (selectedItem == null) return const SizedBox();
                      return Row(
                        children: [
                          Text(
                              isoCodeToEmoji(selectedItem.isoCode!),
                              style: const TextStyle(fontSize: 24)
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "${selectedItem.isoCode} ${selectedItem.phoneCode}",
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      );
                    },

                    decoratorProps: DropDownDecoratorProps(
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 1, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Others.fieldBorderColor,
                            width: 1,
                          ),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(9),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Primary.primary.withAlpha((0.4 * 255).toInt()),
                            width: 2,
                          ),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(9),
                          ),
                        ),
                      ),
                    ),
                    popupProps: PopupProps.menu(
                      showSearchBox: true,
                      constraints: const BoxConstraints(
                        maxHeight: 300,
                        maxWidth: 1000,
                      ),
                      menuProps:  MenuProps(
                        backgroundColor: themeCtrl.isDarkMode.value? Colors.black :Others.menuBg,

                      ),
                      containerBuilder: (context, popupWidget) {
                        return SizedBox(
                          width: 1000,
                          child: popupWidget,
                        );
                      },
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                          hintText: "Search country...",
                          hintStyle: TextStyle(fontSize: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      itemBuilder: (context, item, isDisabled, isSelected) => ListTile(
                        leading: Text(isoCodeToEmoji(item.isoCode!), style: const TextStyle(fontSize: 24)),
                        title: Text(item.isoCode!, style: const TextStyle(fontSize: 12)),
                        trailing: Text(item.phoneCode!, style: const TextStyle(fontSize: 12)),
                        dense: true,
                      ),

                    ),
                  )
              ),
              const SizedBox(width: 6),
              SizedBox(
                width: widget.textFieldWidth - 166,
                child:  TextFormField(
                  key: widget.globalKey,
                  cursorColor: Colors.black,
                  controller: widget.textEditingController,
                  decoration: InputDecoration(
                    hintText: widget.hint,
                    hintStyle: const TextStyle(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                    contentPadding:
                    homeController.isMobile.value
                        ? const EdgeInsets.symmetric(
                      vertical: 16.0,
                      horizontal: 10.0,
                    )
                        : const EdgeInsets.fromLTRB(10, 0, 10, 5),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Others.fieldBorderColor,
                        width: 1,
                      ),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(9),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Primary.primary.withAlpha((0.4 * 255).toInt()),
                        width: 2,
                      ),
                      borderRadius: const BorderRadius.all(
                        Radius.circular(9),
                      ),
                    ),
                    errorStyle: const TextStyle(fontSize: 10.0),
                    focusedErrorBorder: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(9)),
                      borderSide: BorderSide(width: 1, color: Colors.red),
                    ),
                  ),
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: false,
                    signed: true,
                  ),
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.allow(RegExp('[0-9]')),
                    // WhitelistingTextInputFormatter.digitsOnly
                  ],
                  validator: (value) {
                    return widget.validationFunc(value);
                  },
                  onChanged: (value) => widget.onChangedFunc(value),
                ),
              ),
            ],
          ),
        ],
      ),
    ),);
  }
}