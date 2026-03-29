class CashTray {
  int? id;
  int? companyId;
  int? posTerminalId;
  int? posSessionId;
  int? userId;
  String? trayNumber;
  String? status;
  String? openedAt;
  String? closedAt;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  CashTray(
      {this.id,
        this.companyId,
        this.posTerminalId,
        this.posSessionId,
        this.userId,
        this.trayNumber,
        this.status,
        this.openedAt,
        this.closedAt,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  CashTray.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    companyId = json['company_id'];
    posTerminalId = json['pos_terminal_id'];
    posSessionId = json['pos_session_id'];
    userId = json['user_id'];
    trayNumber = json['tray_number'];
    status = json['status'];
    openedAt = json['opened_at'];
    closedAt = json['closed_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['company_id'] = companyId;
    data['pos_terminal_id'] = posTerminalId;
    data['pos_session_id'] = posSessionId;
    data['user_id'] = userId;
    data['tray_number'] = trayNumber;
    data['status'] = status;
    data['opened_at'] = openedAt;
    data['closed_at'] = closedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
