/// title : "ما هو الاسلام"
/// description : "ما هو الاسلام لعباس العقاد"
/// url : "https://dn760003.eu.archive.org/0/items/20211121_20211121_1021/%D9%83%D8%AA%D8%A7%D8%A8%20%D9%85%D8%A7%20%D9%8A%D9%82%D8%A7%D9%84%20%D8%B9%D9%86%20%D8%A7%D9%84%D8%A5%D8%B3%D9%84%D8%A7%D9%85%20-%20%D8%B1%D9%88%D8%A7%D9%8A%D8%A7%D8%AA%D9%8A.pdf"
/// id : "666b4894-dc0e-4dfa-b69c-be3e727e5da0"
/// language_id : "993a6f68-c9b7-4502-a7eb-79d135554fe9"
/// image_url : "https://m.media-amazon.com/images/I/41KXqPJrqNL._SY445_SX342_QL70_FMwebp_.jpg"

class PdfModel {
  PdfModel({
      String? title, 
      String? description, 
      String? url, 
      String? id, 
      String? languageId, 
      String? imageUrl,}){
    _title = title;
    _description = description;
    _url = url;
    _id = id;
    _languageId = languageId;
    _imageUrl = imageUrl;
}

  PdfModel.fromJson(dynamic json) {
    _title = json['title'];
    _description = json['description'];
    _url = json['url'];
    _id = json['id'];
    _languageId = json['language_id'];
    _imageUrl = json['image_url'];
  }
  String? _title;
  String? _description;
  String? _url;
  String? _id;
  String? _languageId;
  String? _imageUrl;
PdfModel copyWith({  String? title,
  String? description,
  String? url,
  String? id,
  String? languageId,
  String? imageUrl,
}) => PdfModel(  title: title ?? _title,
  description: description ?? _description,
  url: url ?? _url,
  id: id ?? _id,
  languageId: languageId ?? _languageId,
  imageUrl: imageUrl ?? _imageUrl,
);
  String? get title => _title;
  String? get description => _description;
  String? get url => _url;
  String? get id => _id;
  String? get languageId => _languageId;
  String? get imageUrl => _imageUrl;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['description'] = _description;
    map['url'] = _url;
    map['id'] = _id;
    map['language_id'] = _languageId;
    map['image_url'] = _imageUrl;
    return map;
  }

}