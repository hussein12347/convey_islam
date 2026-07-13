/// title : "من أين أبدأ"
/// description : "درس قديم أول مرة ينزل \n\nبيتكلم عن خطوات بناء المسلم لتدينه على أساس صحيح ومن أين يبدأ؟"
/// url : "https://youtu.be/Bgjz1VxODjY?si=XGqtvXKAacP0BCDI"
/// id : "179a19ad-e1b9-40bf-8fff-ff419793523a"
/// language_id : "993a6f68-c9b7-4502-a7eb-79d135554fe9"

class YoutubeModel {
  YoutubeModel({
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

  YoutubeModel.fromJson(dynamic json) {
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
YoutubeModel copyWith({  String? title,
  String? description,
  String? url,
  String? id,
  String? languageId,
}) => YoutubeModel(  title: title ?? _title,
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