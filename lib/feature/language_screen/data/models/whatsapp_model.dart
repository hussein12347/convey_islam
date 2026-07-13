/// id : "43dff022-ba41-4597-837d-9cdcfc4d070a"
/// created_at : "2026-07-02 13:56:27.961454+00"
/// number : "+201153743537"
/// name : "Hussein"

class WhatsappModel {
  WhatsappModel({
      String? id, 
      String? createdAt, 
      String? number, 
      String? name,}){
    _id = id;
    _createdAt = createdAt;
    _number = number;
    _name = name;
}

  WhatsappModel.fromJson(dynamic json) {
    _id = json['id'];
    _createdAt = json['created_at'];
    _number = json['number'];
    _name = json['name'];
  }
  String? _id;
  String? _createdAt;
  String? _number;
  String? _name;
WhatsappModel copyWith({  String? id,
  String? createdAt,
  String? number,
  String? name,
}) => WhatsappModel(  id: id ?? _id,
  createdAt: createdAt ?? _createdAt,
  number: number ?? _number,
  name: name ?? _name,
);
  String? get id => _id;
  String? get createdAt => _createdAt;
  String? get number => _number;
  String? get name => _name;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['created_at'] = _createdAt;
    map['number'] = _number;
    map['name'] = _name;
    return map;
  }

}