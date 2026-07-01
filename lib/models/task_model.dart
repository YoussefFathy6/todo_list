import 'dart:convert';

import 'package:equatable/equatable.dart';

TaskModel taskModelFromJson(String str) => TaskModel.fromJson(json.decode(str));

String taskModelToJson(TaskModel data) => json.encode(data.toJson());

class TaskModel extends Equatable {
  final String id;
  final String title;
  final bool isChecked;

  TaskModel({required this.id, required this.title, required this.isChecked});

  TaskModel copyWith({String? id, String? title, bool? isChecked}) => TaskModel(
    id: id ?? this.id,
    title: title ?? this.title,
    isChecked: isChecked ?? this.isChecked,
  );

  factory TaskModel.fromJson(Map<String, dynamic> json) => TaskModel(
    id: json["id"],
    title: json["title"],
    isChecked: json["isChecked"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "isChecked": isChecked,
  };
  @override
  List<Object?> get props => [id, title, isChecked];
}
