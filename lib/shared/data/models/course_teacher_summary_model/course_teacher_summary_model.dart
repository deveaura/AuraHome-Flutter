import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/course_teacher_summary.dart';

part 'course_teacher_summary_model.freezed.dart';
part 'course_teacher_summary_model.g.dart';

@freezed
abstract class CourseTeacherSummaryModel with _$CourseTeacherSummaryModel {
  const factory CourseTeacherSummaryModel({
    required int id,
    required String name,
  }) = _CourseTeacherSummaryModel;

  const CourseTeacherSummaryModel._();

  factory CourseTeacherSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$CourseTeacherSummaryModelFromJson(json);

  CourseTeacherSummary toEntity() => CourseTeacherSummary(id: id, name: name);
}
