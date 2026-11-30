import 'package:logix_optiflow/features/clinical/domain/clinical_record.dart';
import 'package:logix_optiflow/core/localization/app_text.dart';

enum CareStep { examination, history, prescription, done }

class PrescriptionForm {
  PrescriptionForm(
      {this.sphereOD = '',
      this.cylinderOD = '',
      this.axisOD = '',
      this.sphereOS = '',
      this.cylinderOS = '',
      this.axisOS = '',
      this.addition = '',
      this.treatment = '',
      this.recommendedFrameType = ''});
  String sphereOD,
      cylinderOD,
      axisOD,
      sphereOS,
      cylinderOS,
      axisOS,
      addition,
      treatment,
      recommendedFrameType;

  factory PrescriptionForm.fromValues(PrescriptionValues values) =>
      PrescriptionForm(
        sphereOD: values.sphereOd?.toStringAsFixed(2) ?? '',
        cylinderOD: values.cylinderOd?.toStringAsFixed(2) ?? '',
        axisOD: values.axisOd?.toInt().toString() ?? '',
        sphereOS: values.sphereOs?.toStringAsFixed(2) ?? '',
        cylinderOS: values.cylinderOs?.toStringAsFixed(2) ?? '',
        axisOS: values.axisOs?.toInt().toString() ?? '',
        addition: values.addition?.toStringAsFixed(2) ?? '',
        treatment: values.treatment ?? '',
        recommendedFrameType: values.recommendedFrameType ?? '',
      );

  PrescriptionValues validate() {
    num diopters(String value, String label, int limit) {
      final number = num.tryParse(
          value.trim().replaceAll(',', '.').replaceFirst(RegExp(r'^\+'), ''));
      if (number == null || !number.isFinite) {
        throw FormatException(AppText.current.enterValue(label));
      }
      if (number < -limit || number > limit) {
        throw FormatException(AppText.current.valueMustBeBetween(label, '$limit'));
      }
      return number;
    }

    int axis(String value, String label) {
      final number = int.tryParse(value.trim());
      if (number == null || number < 0 || number > 180) {
        throw FormatException(AppText.current.axisMustBeBetween(label));
      }
      return number;
    }

    final add = addition.trim().isEmpty
        ? null
        : num.tryParse(addition
            .trim()
            .replaceAll(',', '.')
            .replaceFirst(RegExp(r'^\+'), ''));
    if (addition.trim().isNotEmpty &&
        (add == null || !add.isFinite || add < 0 || add > 4)) {
      throw FormatException(AppText.current.additionMustBeBetween);
    }
    if (treatment.length > 255 || recommendedFrameType.length > 255) {
      throw FormatException(AppText.current.treatmentFrameMaxLength);
    }
    return PrescriptionValues(
      sphereOd: diopters(sphereOD, AppText.current.sphereOd, 30),
      cylinderOd: diopters(cylinderOD, AppText.current.cylinderOd, 10),
      axisOd: axis(axisOD, AppText.current.axisOd),
      sphereOs: diopters(sphereOS, AppText.current.sphereOs, 30),
      cylinderOs: diopters(cylinderOS, AppText.current.cylinderOs, 10),
      axisOs: axis(axisOS, AppText.current.axisOs),
      addition: add,
      treatment: treatment.trim().isEmpty ? null : treatment.trim(),
      recommendedFrameType: recommendedFrameType.trim().isEmpty
          ? null
          : recommendedFrameType.trim(),
    );
  }
}

MedicalHistory validateMedicalHistory(
    String allergies, String conditions, String family) {
  List<String> items(String value) {
    final list = value
        .split(RegExp(r'[,;\n]'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toSet()
        .toList();
    if (list.length > 20) {
      throw FormatException(AppText.current.maxItemsPerField);
    }
    if (list.any((s) => s.length > 100)) {
      throw FormatException(AppText.current.maxCharsPerItem);
    }
    return list;
  }

  if (family.length > 1000) {
    throw FormatException(AppText.current.familyHistoryMaxLength);
  }
  return MedicalHistory(
      allergies: items(allergies),
      previousConditions: items(conditions),
      familyOcularHistory: family.trim().isEmpty ? null : family.trim());
}
