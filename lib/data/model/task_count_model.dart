class TaskCountModel {
  final String status;
  final int count;

  TaskCountModel({required this.status, required this.count});

  factory TaskCountModel.fromJson(Map<String, dynamic> jsonData) {
    return TaskCountModel(status: jsonData['_id'], count: jsonData['sum']);
  }
}
