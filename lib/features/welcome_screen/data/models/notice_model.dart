class NoticeResponseModel {
  List<NoticeModel> data;
  String? message;
  bool success;

  NoticeResponseModel({
    this.data = const [],
    this.message,
    this.success = false,
  });

  factory NoticeResponseModel.fromJson(Map<String, dynamic> json) {
    return NoticeResponseModel(
      data: json['Data'] != null
          ? List<NoticeModel>.from(
              json['Data'].map(
                (x) => NoticeModel.fromJson(x),
              ),
            )
          : [],
      message: json['Message'],
      success: json['Success'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Data': data.map((x) => x.toJson()).toList(),
      'Message': message,
      'Success': success,
    };
  }
}

class NoticeModel {
  int noticeInfoID;
  String title;
  String description;
  String validFrom;
  String validTo;
  int orderKey;
  int status;

  NoticeModel({
    this.noticeInfoID = 0,
    this.title = '',
    this.description = '',
    this.validFrom = '',
    this.validTo = '',
    this.orderKey = 0,
    this.status = 0,
  });

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      noticeInfoID: (json['noticeInfoID'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      validFrom: json['validFrom']?.toString() ?? '',
      validTo: json['validTo']?.toString() ?? '',
      orderKey: (json['orderKey'] as num?)?.toInt() ?? 0,
      status: (json['status'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'noticeInfoID': noticeInfoID,
      'title': title,
      'description': description,
      'validFrom': validFrom,
      'validTo': validTo,
      'orderKey': orderKey,
      'status': status,
    };
  }
}
