import 'package:vita_pos/Models/RolesAndPermissions/permissions.dart';

class PermissionsPaginationResponse {
  final List<PermissionModel> permissions;
  final int currentPage;
  final int lastPage;

  PermissionsPaginationResponse({
    required this.permissions,
    required this.currentPage,
    required this.lastPage,
  });

  factory PermissionsPaginationResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    return PermissionsPaginationResponse(
      permissions: (data['data'] as List)
          .map((e) => PermissionModel.fromJson(e))
          .toList(),
      currentPage: data['current_page'],
      lastPage: data['last_page'],
    );
  }
}
