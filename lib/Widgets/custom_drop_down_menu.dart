
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Controllers/theme_controller.dart';
import '../const/colors.dart';

class CustomDropdownMenu extends StatelessWidget {
  final double width;
  final TextEditingController controller;
  final List<String> options;
  final String? hint;
  final bool isEnabled;
  final ValueChanged<String?> onSelected;
  const CustomDropdownMenu({
    super.key,
    required this.width,
    required this.controller,
    required this.options,
    required this.onSelected, this.hint, this.isEnabled=true,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeCtrl = Get.find();
    
    return  Obx(() => DropdownMenu<String>(
      enabled:isEnabled,
      width:width,
      enableSearch: true,
      controller: controller,
      hintText: hint??'',
      inputDecorationTheme: InputDecorationTheme(
        // filled: true,
        hintStyle: const TextStyle(
            fontStyle: FontStyle.italic),
        contentPadding:
        const EdgeInsets.fromLTRB(20, 0, 25, 5),
        // outlineBorder: BorderSide(color: Colors.black,),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: Others.fieldBorderColor,
              width: 1),
          borderRadius: const BorderRadius.all(
              Radius.circular(9)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
              color: Primary.primary.withAlpha((0.4 * 255).toInt()),
              width: 2),
          borderRadius: const BorderRadius.all(
              Radius.circular(9)),
        ),
      ),
      menuHeight: 250,
      menuStyle: MenuStyle(
        backgroundColor: WidgetStateProperty.all<Color>(themeCtrl.isDarkMode.value? Colors.black :Others.menuBg),
      ),
      dropdownMenuEntries: options
          .map<DropdownMenuEntry<String>>(
              (String option) {
            return DropdownMenuEntry<String>(
              value: option,
              label: option,
            );
          }).toList(),
      enableFilter: true,
      onSelected: (String? val) {
        onSelected(val);
      },
    ),);
  }
}


class CustomDropdownMenuWithObjects<T> extends StatelessWidget {
  final double fieldWidth;
  final double rowWidth;
  final TextEditingController controller;
  final List<T> options;
  final String? hint;
  final String? text;
  final bool isEnabled;
  final ValueChanged<T?> onSelected;

  /// Function to convert object to display string
  final String Function(T) itemLabel;

  const CustomDropdownMenuWithObjects({
    super.key,
    required this.fieldWidth,
    required this.rowWidth,
    required this.controller,
    required this.options,
    required this.onSelected,
    required this.itemLabel,
    this.hint,
    this.text,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeCtrl = Get.find();

    return Obx(() => SizedBox(
      width: rowWidth,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if(text!=null) SizedBox(
              width: rowWidth-fieldWidth,
              child: Text(text!)),
          DropdownMenu<T>(
            enabled: isEnabled,
            width: fieldWidth,
            enableSearch: true,
            controller: controller,
            hintText: hint ?? '',
            inputDecorationTheme: InputDecorationTheme(
              hintStyle: const TextStyle(fontStyle: FontStyle.italic),
              contentPadding: const EdgeInsets.fromLTRB(20, 0, 25, 5),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Others.fieldBorderColor,
                  width: 1,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(9)),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: Primary.primary.withAlpha((0.4 * 255).toInt()),
                  width: 2,
                ),
                borderRadius: const BorderRadius.all(Radius.circular(9)),
              ),
            ),
            menuHeight: 250,
            menuStyle: MenuStyle(
              backgroundColor: WidgetStateProperty.all<Color>(themeCtrl.isDarkMode.value? Colors.black :Others.menuBg),
            ),
            dropdownMenuEntries: options
                .map<DropdownMenuEntry<T>>(
                  (T option) => DropdownMenuEntry<T>(
                value: option,
                label: itemLabel(option), // use custom label function
              ),
            )
                .toList(),
            enableFilter: true,
            onSelected: (T? val) {
              onSelected(val);
            },
          ),
        ],
      ),
    ),);
  }
}


class CustomDropdownMenuWithObjectsWithPagination<T>
    extends StatefulWidget {
  final double fieldWidth;
  final double rowWidth;
  final TextEditingController controller;
  final List<T> options;
  final String? hint;
  final String? text;
  final bool isEnabled;
  final ValueChanged<T?> onSelected;

  /// convert object to display string
  final String Function(T) itemLabel;

  /// pagination
  final bool isMoreDataAvailable;
  final VoidCallback? onShowMore;

  const CustomDropdownMenuWithObjectsWithPagination({
    super.key,
    required this.fieldWidth,
    required this.rowWidth,
    required this.controller,
    required this.options,
    required this.onSelected,
    required this.itemLabel,
    required this.isMoreDataAvailable,
    this.onShowMore,
    this.hint,
    this.text,
    this.isEnabled = true,
  });

  @override
  State<CustomDropdownMenuWithObjectsWithPagination<T>> createState() =>
      _CustomDropdownMenuWithObjectsWithPaginationState<T>();
}

class _CustomDropdownMenuWithObjectsWithPaginationState<T>
    extends State<CustomDropdownMenuWithObjectsWithPagination<T>> {
  late List<T> _filteredOptions;

  @override
  void initState() {
    super.initState();
    _filteredOptions = widget.options;
    widget.controller.addListener(_handleSearch);
  }

  @override
  void didUpdateWidget(
      covariant CustomDropdownMenuWithObjectsWithPagination<T> oldWidget) {
    super.didUpdateWidget(oldWidget);

    // if (widget.options != oldWidget.options) {
    //   _filteredOptions = widget.options;
    // }
    if (widget.options != oldWidget.options) {
      setState(() {
        _filteredOptions = widget.options;
      });
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleSearch);
    super.dispose();
  }

  void _handleSearch() {
    final filter = widget.controller.text.toLowerCase();

    setState(() {
      _filteredOptions = widget.options.where((option) {
        final label = widget.itemLabel(option).toLowerCase();
        return label.contains(filter);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ThemeController themeCtrl = Get.find();

    return Obx(
          () => SizedBox(
        width: widget.rowWidth,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (widget.text != null)
              SizedBox(
                width: widget.rowWidth - widget.fieldWidth,
                child: Text(widget.text!),
              ),
            DropdownMenu<dynamic>(
              enabled: widget.isEnabled,
              width: widget.fieldWidth,
              enableSearch: true,
              controller: widget.controller,
              hintText: widget.hint ?? '',
              menuHeight: 250,
              menuStyle: MenuStyle(
                backgroundColor: WidgetStateProperty.all<Color>(
                  themeCtrl.isDarkMode.value
                      ? Colors.black
                      : Others.menuBg,
                ),
              ),
              inputDecorationTheme: InputDecorationTheme(
                hintStyle:
                const TextStyle(fontStyle: FontStyle.italic),
                contentPadding:
                const EdgeInsets.fromLTRB(20, 0, 25, 5),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Others.fieldBorderColor,
                    width: 1,
                  ),
                  borderRadius:
                  const BorderRadius.all(Radius.circular(9)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Primary.primary
                        .withAlpha((0.4 * 255).toInt()),
                    width: 2,
                  ),
                  borderRadius:
                  const BorderRadius.all(Radius.circular(9)),
                ),
              ),
              dropdownMenuEntries: [
                /// normal items
                ..._filteredOptions.map<DropdownMenuEntry<dynamic>>(
                      (T option) => DropdownMenuEntry<dynamic>(
                    value: option,
                    label: widget.itemLabel(option),
                  ),
                ),

                /// show more item
                if (widget.isMoreDataAvailable &&
                    widget.onShowMore != null)
                  DropdownMenuEntry<dynamic>(
                    value: "__show_more__",
                    label: "Show more...",
                  ),
                  // DropdownMenuEntry<dynamic>(
                  //   value: "__show_more__",
                  //   label: "",
                  //   labelWidget: Center(
                  //     child: GestureDetector(
                  //       onTap: () {
                  //         widget.onShowMore!();
                  //       },
                  //       child: Padding(
                  //         padding: const EdgeInsets.symmetric(
                  //             vertical: 8.0),
                  //         child: Text(
                  //           "show more...",
                  //           style: TextStyle(
                  //             color: Primary.primary,
                  //             fontWeight: FontWeight.bold,
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // ),
              ],
                onSelected: (val) {
                  if (val == "__show_more__") {
                    widget.onShowMore?.call();

                    widget.controller.text = "";

                    return;
                  }

                  widget.onSelected(val as T?);
                },
            ),
          ],
        ),
      ),
    );
  }
}





abstract class _DropdownItem<T> {}

class _ValueItem<T> extends _DropdownItem<T> {
  final T value;
  _ValueItem(this.value);
}

class _ClickableItem<T> extends _DropdownItem<T> {}

class SmartDropdownWithObjects<T> extends StatelessWidget {
  final double fieldWidth;
  final double rowWidth;
  final TextEditingController controller;
  final List<T> options;

  final String? hint;
  final String? text;
  final bool isEnabled;

  final ValueChanged<T> onSelected;
  final String Function(T) itemLabel;

  final String? clickableOptionText;
  final VoidCallback? onTapClickableOption;

  const SmartDropdownWithObjects({
    super.key,
    required this.fieldWidth,
    required this.rowWidth,
    required this.controller,
    required this.options,
    required this.onSelected,
    required this.itemLabel,
    this.hint,
    this.text,
    this.isEnabled = true,
    this.clickableOptionText,
    this.onTapClickableOption,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeController themeCtrl = Get.find();

    final List<_DropdownItem<T>> items = [
      if (clickableOptionText != null) _ClickableItem<T>(),
      ...options.map((e) => _ValueItem<T>(e)),
    ];

    return Obx(
          () => SizedBox(
        width: rowWidth,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (text != null)
              SizedBox(
                width: rowWidth - fieldWidth,
                child: Text(text!),
              ),

            DropdownMenu<_DropdownItem<T>>(
              enabled: isEnabled,
              width: fieldWidth,
              controller: controller,
              hintText: hint ?? '',
              enableSearch: true,
              enableFilter: true,
              menuHeight: 250,

              inputDecorationTheme: InputDecorationTheme(
                hintStyle: const TextStyle(fontStyle: FontStyle.italic),
                contentPadding: const EdgeInsets.fromLTRB(20, 0, 25, 5),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Others.fieldBorderColor,
                    width: 1,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(9)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Primary.primary.withAlpha((0.4 * 255).toInt()),
                    width: 2,
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(9)),
                ),
              ),

              menuStyle: MenuStyle(
                backgroundColor: WidgetStateProperty.all<Color>(
                  themeCtrl.isDarkMode.value
                      ? Colors.black
                      : Others.menuBg,
                ),
              ),

              dropdownMenuEntries: items.map(
                    (item) {
                  if (item is _ClickableItem<T>) {
                    return DropdownMenuEntry<_DropdownItem<T>>(
                      value: item,
                      label: '',
                      labelWidget: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(
                          clickableOptionText!,
                          style: TextStyle(
                            color: Primary.primary,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    );
                  }

                  final valueItem = item as _ValueItem<T>;
                  return DropdownMenuEntry<_DropdownItem<T>>(
                    value: valueItem,
                    label: itemLabel(valueItem.value),
                  );
                },
              ).toList(),

              onSelected: (item) {
                if (item is _ClickableItem<T>) {
                  onTapClickableOption?.call();
                } else if (item is _ValueItem<T>) {
                  onSelected(item.value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}




