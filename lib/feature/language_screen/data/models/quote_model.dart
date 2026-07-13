/// id : "22fc83b1-780c-4449-ad0d-44c6e48c69c4"
/// created_at : "2026-07-06 23:33:00.527765+00"
/// quote : "Good"
/// language_id : "bd4ed5c4-12e5-4df7-b7b2-06b4930cae8e"

class QuoteModel {
  QuoteModel({
      String? id, 
      String? createdAt, 
      String? quote, 
      String? languageId,}){
    _id = id;
    _createdAt = createdAt;
    _quote = quote;
    _languageId = languageId;
}

  QuoteModel.fromJson(dynamic json) {
    _id = json['id'];
    _createdAt = json['created_at'];
    _quote = json['quote'];
    _languageId = json['language_id'];
  }
  String? _id;
  String? _createdAt;
  String? _quote;
  String? _languageId;
QuoteModel copyWith({  String? id,
  String? createdAt,
  String? quote,
  String? languageId,
}) => QuoteModel(  id: id ?? _id,
  createdAt: createdAt ?? _createdAt,
  quote: quote ?? _quote,
  languageId: languageId ?? _languageId,
);
  String? get id => _id;
  String? get createdAt => _createdAt;
  String? get quote => _quote;
  String? get languageId => _languageId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['created_at'] = _createdAt;
    map['quote'] = _quote;
    map['language_id'] = _languageId;
    return map;
  }

}