/// title : "القرآن الكريم"
/// description : "كلام الله المعجز"
/// url : "https://www.rslan.info/2023/chains/fadael_quran/02_01.mp3"
/// id : "e5a2c5d8-e5a4-4d84-ba47-7c660afe6b89"
/// language_id : "993a6f68-c9b7-4502-a7eb-79d135554fe9"

class AudioModel {
  AudioModel({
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

  AudioModel.fromJson(dynamic json) {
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
AudioModel copyWith({  String? title,
  String? description,
  String? url,
  String? id,
  String? languageId,
}) => AudioModel(  title: title ?? _title,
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