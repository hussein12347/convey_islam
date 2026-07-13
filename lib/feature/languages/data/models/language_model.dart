class LanguageModel {
  LanguageModel({
    String? title,
    String? imgUrl,
    String? titleAr,
    String? mainAudio,
    String? createdAt,
    String? mainAudioTitle,
    String? mainAudioDescription,
    String? id,
    bool? isFavorite, // تمت الإضافة هنا
  }) {
    _title = title;
    _imgUrl = imgUrl;
    _titleAr = titleAr;
    _mainAudio = mainAudio;
    _createdAt = createdAt;
    _mainAudioTitle = mainAudioTitle;
    _mainAudioDescription = mainAudioDescription;
    _id = id;
    _isFavorite = isFavorite ?? false; // القيمة الافتراضية false
  }

  LanguageModel.fromJson(dynamic json) {
    _title = json['title'];
    _imgUrl = json['img_url'];
    _titleAr = json['title_ar'];
    _mainAudio = json['main_audio'];
    _createdAt = json['created_at'];
    _mainAudioTitle = json['main_audio_title'];
    _mainAudioDescription = json['main_audio_description'];
    _id = json['id'];
    _isFavorite = json['is_favorite'] ?? false; // تحسباً لوجودها في الـ API مستقبلاً
  }

  String? _title;
  String? _imgUrl;
  String? _titleAr;
  String? _mainAudio;
  String? _createdAt;
  String? _mainAudioTitle;
  String? _mainAudioDescription;
  String? _id;
  bool? _isFavorite; // تمت الإضافة هنا

  LanguageModel copyWith({
    String? title,
    String? imgUrl,
    String? titleAr,
    String? mainAudio,
    String? createdAt,
    String? mainAudioTitle,
    String? mainAudioDescription,
    String? id,
    bool? isFavorite, // تمت الإضافة هنا
  }) =>
      LanguageModel(
        title: title ?? _title,
        imgUrl: imgUrl ?? _imgUrl,
        titleAr: titleAr ?? _titleAr,
        mainAudio: mainAudio ?? _mainAudio,
        createdAt: createdAt ?? _createdAt,
        mainAudioTitle: mainAudioTitle ?? _mainAudioTitle,
        mainAudioDescription: mainAudioDescription ?? _mainAudioDescription,
        id: id ?? _id,
        isFavorite: isFavorite ?? _isFavorite, // تمت الإضافة هنا
      );

  String? get title => _title;
  String? get imgUrl => _imgUrl;
  String? get titleAr => _titleAr;
  String? get mainAudio => _mainAudio;
  String? get createdAt => _createdAt;
  String? get mainAudioTitle => _mainAudioTitle;
  String? get mainAudioDescription => _mainAudioDescription;
  String? get id => _id;
  bool? get isFavorite => _isFavorite; // تمت الإضافة هنا

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = _title;
    map['img_url'] = _imgUrl;
    map['title_ar'] = _titleAr;
    map['main_audio'] = _mainAudio;
    map['created_at'] = _createdAt;
    map['main_audio_title'] = _mainAudioTitle;
    map['main_audio_description'] = _mainAudioDescription;
    map['id'] = _id;
    map['is_favorite'] = _isFavorite; // تمت الإضافة هنا
    return map;
  }
}