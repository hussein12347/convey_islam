/// title : "أركان الإسلام"
/// description : "ما هي أركان الاسلام"
/// url : "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSiW0RszlfPx9OZDiWkeTYq2qMQ6wbeUn9RalwObHfX8lxfxe13Tc-Q6dH5&s=10"
/// id : "397eee4b-559f-4b51-832b-77a2e9197761"
/// language_id : "993a6f68-c9b7-4502-a7eb-79d135554fe9"

class GalleriesModel {
  GalleriesModel({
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

  GalleriesModel.fromJson(dynamic json) {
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
GalleriesModel copyWith({  String? title,
  String? description,
  String? url,
  String? id,
  String? languageId,
}) => GalleriesModel(  title: title ?? _title,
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