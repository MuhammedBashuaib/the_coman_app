Map<String, dynamic> loginSchema = {
  "theme": {
    "background_gradient": ["#667eea", "#764ba2"],
    "card_color": "#FFFFFF",
    "primary_color": "#6B8AFE",
  },
  "content": [
    {
      "type": "logo",
      "url": "https://cdn-icons-png.flaticon.com/512/5087/5087579.png",
    },
    {
      "type": "header",
      "title": "مرحباً بك مجدداً",
      "subtitle": "قم بتسجيل الدخول للمتابعة",
    },
    {
      "type": "input",
      "hint": "البريد الإلكتروني",
      "icon": "mail_outline",
      "field_key": "email",
    },
    {
      "type": "input",
      "hint": "كلمة المرور",
      "icon": "lock_outline",
      "is_password": true,
      "field_key": "password",
    },
    {"type": "text_link", "text": "نسيت كلمة المرور؟", "alignment": "right"},
    {
      "type": "button",
      "text": "تسجيل الدخول",
      "action": "login_submit",
      "has_shadow": true,
    },
    {"type": "divider", "text": "أو عبر"},
    {
      "type": "social_row",
      "platforms": ["google", "apple", "facebook"],
    },
  ],
};

Map<String, dynamic> sebhaSchema = {
  "theme": {
    "primary_gradient": ["#0F2027", "#203A43", "#2c5364"],
    "glass_effect": "rgba(255, 255, 255, 0.1)",
  },
  "content": [
    {
      "type": "header_section",
      "title": "سُبْحَة",
      "subtitle": "اذكر الله يذكرك",
    },
    {"type": "digital_counter", "field_key": "sebha_count"},
    {"type": "tasbeeh_button", "text": "اضغط للتسبيح", "action": "increment"},
    {"type": "reset_action", "text": "تصفير العداد", "action": "reset"},
  ],
};
