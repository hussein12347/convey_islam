/// id : "e8491218-ea3e-4e09-af25-861a6e66e521"
/// created_at : "2026-07-09 19:45:04.476365+00"
/// title : "the islam"
/// body : "the islam body"
/// language_id : "bd4ed5c4-12e5-4df7-b7b2-06b4930cae8e"

class TextModel {
  TextModel({
      String? id, 
      String? createdAt, 
      String? title, 
      String? body, 
      String? languageId,}){
    _id = id;
    _createdAt = createdAt;
    _title = title;
    _body = body;
    _languageId = languageId;
}

  TextModel.fromJson(dynamic json) {
    _id = json['id'];
    _createdAt = json['created_at'];
    _title = json['title'];
    _body = json['body'];
    _languageId = json['language_id'];
  }
  String? _id;
  String? _createdAt;
  String? _title;
  String? _body;
  String? _languageId;
TextModel copyWith({  String? id,
  String? createdAt,
  String? title,
  String? body,
  String? languageId,
}) => TextModel(  id: id ?? _id,
  createdAt: createdAt ?? _createdAt,
  title: title ?? _title,
  body: body ?? _body,
  languageId: languageId ?? _languageId,
);
  String? get id => _id;
  String? get createdAt => _createdAt;
  String? get title => _title;
  String? get body => _body;
  String? get languageId => _languageId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['created_at'] = _createdAt;
    map['title'] = _title;
    map['body'] = _body;
    map['language_id'] = _languageId;
    return map;
  }

}