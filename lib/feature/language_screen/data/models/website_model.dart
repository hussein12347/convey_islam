/// title : "Islam"
/// description : "موقع اسلامي شامل"
/// url : "https://www.islam.org.uk/"
/// id : "87e23971-afc3-4342-b6e0-9af1cb4120df"
/// language_id : "993a6f68-c9b7-4502-a7eb-79d135554fe9"

class WebsiteModel {
  WebsiteModel({
      String? title, 
      String? description, 
      String? url, 
      String? id, 
      String? languageId,}){
    _title = title;
    _description = description;
    _url = url;
    _id = id;
    _languageId = languageId;
}

  WebsiteModel.fromJson(dynamic json) {
    _title = json['title'];
    _description = json['description'];
    _url = json['url'];
    _id = json['id'];
    _languageId = json['language_id'];
  }
  String? _title;
  String? _description;
  String? _url;
  String? _id;
  String? _languageId;
WebsiteModel copyWith({  String? title,
  String? description,
  String? url,
  String? id,
  String? languageId,
}) => WebsiteModel(  title: title ?? _title,
  description: description ?? _description,
  url: url ?? _url,
  id: id ?? _id,
  languageId: languageId ?? _languageId,
);
  String? get title => _title;
  String? get description => _description;
  String? get url => _url;
  String? get id => _id;
  String? get languageId => _languageId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['description'] = _description;
    map['url'] = _url;
    map['id'] = _id;
    map['language_id'] = _languageId;
    return map;
  }

}