import json
import os

# 1. المسار الدقيق لمجلد الترجمات
folder_path = r"E:\projects\convey_islam\lib\l10n"

# 2. قاموس الترجمات لـ "كلمات تحفيزية"
translations_data={
    "af": {"texts": "Tekste"},
    "am": {"texts": "ጽሑፎች"},
    "ar": {"texts": "نصوص"},
    "as": {"texts": "পাঠসমূহ"},
    "az": {"texts": "Mətnlər"},
    "be": {"texts": "Тэксты"},
    "bg": {"texts": "Текстове"},
    "bn": {"texts": "পাঠ্যসমূহ"},
    "bs": {"texts": "Tekstovi"},
    "ca": {"texts": "Textos"},
    "cs": {"texts": "Texty"},
    "cy": {"texts": "Testunau"},
    "da": {"texts": "Tekster"},
    "de": {"texts": "Texte"},
    "el": {"texts": "Κείμενα"},
    "en": {"texts": "Texts"},
    "es": {"texts": "Textos"},
    "et": {"texts": "Tekstid"},
    "eu": {"texts": "Testuak"},
    "fa": {"texts": "متون"},
    "fi": {"texts": "Tekstit"},
    "fil": {"texts": "Mga Teksto"},
    "fr": {"texts": "Textes"},
    "ga": {"texts": "Téacsanna"},
    "gl": {"texts": "Textos"},
    "gu": {"texts": "લખાણો"},
    "he": {"texts": "טקסטים"},
    "hi": {"texts": "पाठ"},
    "hr": {"texts": "Tekstovi"},
    "hu": {"texts": "Szövegek"},
    "hy": {"texts": "Տեքստեր"},
    "id": {"texts": "Teks"},
    "is": {"texts": "Textar"},
    "it": {"texts": "Testi"},
    "ja": {"texts": "テキスト"},
    "ka": {"texts": "ტექსტები"},
    "kk": {"texts": "Мәтіндер"},
    "km": {"texts": "អត្ថបទ"},
    "kn": {"texts": "ಪಠ್ಯಗಳು"},
    "ko": {"texts": "텍스트"},
    "ky": {"texts": "Тексттер"},
    "lo": {"texts": "ຂໍ້ຄວາມ"},
    "lt": {"texts": "Tekstai"},
    "lv": {"texts": "Teksti"},
    "mk": {"texts": "Текстови"},
    "ml": {"texts": "വാചകങ്ങൾ"},
    "mn": {"texts": "Текстүүд"},
    "mr": {"texts": "मजकूर"},
    "ms": {"texts": "Teks"},
    "my": {"texts": "စာသားများ"},
    "ne": {"texts": "पाठहरू"},
    "nl": {"texts": "Teksten"},
    "no": {"texts": "Tekster"},
    "or": {"texts": "ପାଠ୍ୟଗୁଡ଼ିକ"},
    "pa": {"texts": "ਟੈਕਸਟ"},
    "pl": {"texts": "Teksty"},
    "ps": {"texts": "متنونه"},
    "pt": {"texts": "Textos"},
    "ro": {"texts": "Texte"},
    "ru": {"texts": "Тексты"},
    "si": {"texts": "පෙළ"},
    "sk": {"texts": "Texty"},
    "sl": {"texts": "Besedila"},
    "sq": {"texts": "Tekstet"},
    "sr": {"texts": "Текстови"},
    "sv": {"texts": "Texter"},
    "sw": {"texts": "Maandishi"},
    "ta": {"texts": "உரைகள்"},
    "te": {"texts": "వచనాలు"},
    "th": {"texts": "ข้อความ"},
    "tk": {"texts": "Tekstler"},
    "tr": {"texts": "Metinler"},
    "uk": {"texts": "Тексти"},
    "ur": {"texts": "نصوص"},
    "uz": {"texts": "Matnlar"},
    "vi": {"texts": "Văn bản"},
    "zh": {"texts": "文本"},
    "zu": {"texts": "Imibhalo"}
}


def update_json_files():
    if not os.path.exists(folder_path):
        print(f"❌ المجلد غير موجود: '{folder_path}'")
        return

    for lang_code, new_data in translations_data.items():
        possible_filenames = [
            f"intl_{lang_code}.arb",
            f"{lang_code}.arb",
            f"{lang_code}.json"
        ]
        
        file_path = None
        for name in possible_filenames:
            temp_path = os.path.join(folder_path, name)
            if os.path.exists(temp_path):
                file_path = temp_path
                break
                
        if file_path:
            with open(file_path, 'r', encoding='utf-8') as file:
                try:
                    existing_data = json.load(file)
                except json.JSONDecodeError:
                    print(f"❌ خطأ في الملف: {os.path.basename(file_path)}")
                    continue

            changes_made = False

            for key, value in new_data.items():
                if key not in existing_data:
                    existing_data[key] = value
                    changes_made = True

            if changes_made:
                with open(file_path, 'w', encoding='utf-8') as file:
                    json.dump(existing_data, file, ensure_ascii=False, indent=2)
                print(f"✅ تم إضافة motivationalWords: {os.path.basename(file_path)}")
            else:
                print(f"ℹ️ موجود مسبقاً: {os.path.basename(file_path)}")
        else:
            print(f"⚠️ ملف غير موجود للغة: {lang_code}")

if __name__ == "__main__":
    print("🚀 جاري إضافة 'كلمات تحفيزية' لجميع اللغات...")
    update_json_files()
    print("🎉 تم الانتهاء!")