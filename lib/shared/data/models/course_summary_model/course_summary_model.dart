import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/course_summary.dart';

part 'course_summary_model.freezed.dart';
part 'course_summary_model.g.dart';

@freezed
abstract class CourseSummaryModel with _$CourseSummaryModel {
  const factory CourseSummaryModel({required int id, required String name}) =
      _CourseSummaryModel;

  const CourseSummaryModel._();

  factory CourseSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$CourseSummaryModelFromJson(json);

  CourseSummary toEntity() => CourseSummary(id: id, name: name);
}
