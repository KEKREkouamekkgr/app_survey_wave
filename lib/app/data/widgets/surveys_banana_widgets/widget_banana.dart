import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class WidgetBanana {
  // =========================
  // TEXT FORM FIELD CUSTOM
  // =========================
  static Widget customTextFormField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    IconData? prefixIcon,
    VoidCallback? onTap,
    bool readOnly = false,
    bool enabled = true,
    FocusNode? focusNode,
    TextInputType keyboardType = TextInputType.text,
    AutovalidateMode autovalidateMode = AutovalidateMode.onUserInteraction,
    String? Function(String?)? validator,
    List<TextInputFormatter>? inputFormatters,
    Color? fillColor,
    InputBorder? border,
    ValueChanged<String>? onFieldSubmitted,
  }) {
    return TextFormField(
      controller: controller,
      onTap: onTap,
      focusNode: focusNode,
      readOnly: readOnly,
      enabled: enabled,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      autovalidateMode: autovalidateMode,
      validator: validator,
      onFieldSubmitted: onFieldSubmitted,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        border: border ?? const OutlineInputBorder(),
        filled: fillColor != null,
        fillColor: fillColor,
      ),
    );
  }

  // =========================
  // RADIO LIST TILE (GETX)
  // =========================
  static Widget customRadioTile({
    required String title,
    required String value,
    required RxnString groupValue, // ✅ CHANGÉ
    required Function(String) onChanged,
  }) {
    return Obx(
      () => RadioListTile<String>(
        title: Text(title),
        value: value,
        groupValue: groupValue.value, // peut être null
        onChanged: (val) {
          if (val != null) {
            onChanged(val);
          }
        },
      ),
    );
  }

  static Widget customCheckboxTile({
    required String title,
    required RxBool value,
    required VoidCallback onChanged,
  }) {
    return Obx(
      () => CheckboxListTile(
        title: Text(title),
        value: value.value,
        onChanged: (_) => onChanged(),
      ),
    );
  }
}
