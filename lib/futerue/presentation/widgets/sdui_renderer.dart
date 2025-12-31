import 'package:flutter/material.dart';

Widget buildSduiRenderer(Map<String, dynamic> data, BuildContext context) {
  switch (data['type']) {
    case 'logo':
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Image.network(data['url'], height: 80),
      );
    case 'header':
      return Column(
        children: [
          Text(
            data['title'],
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
            ),
          ),
          Text(
            data['subtitle'],
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 25),
        ],
      );
    case 'input':
      return Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: TextField(
          obscureText: data['is_password'] ?? false,
          decoration: InputDecoration(
            prefixIcon: Icon(getIcon(data['icon'])),
            hintText: data['hint'],
            filled: true,
            fillColor: Colors.grey[100],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      );
    case 'text_link':
      return Align(
        alignment: data['alignment'] == 'right'
            ? Alignment.centerRight
            : Alignment.centerLeft,
        child: TextButton(
          onPressed: () {},
          child: Text(
            data['text'],
            style: const TextStyle(color: Colors.blueAccent),
          ),
        ),
      );
    case 'button':
      return Container(
        width: double.infinity,
        height: 55,
        margin: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: const LinearGradient(
            colors: [Color(0xFF667eea), Color(0xFF764ba2)],
          ),
          boxShadow: data['has_shadow']
              ? [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ]
              : [],
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
          ),
          onPressed: () => handleAction(data['action'], context),
          child: Text(
            data['text'],
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      );
    case 'divider':
      return Row(
        children: [
          const Expanded(child: Divider()),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              data['text'],
              style: TextStyle(color: Colors.grey[500]),
            ),
          ),
          const Expanded(child: Divider()),
        ],
      );
    case 'social_row':
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: (data['platforms'] as List)
            .map(
              (p) => IconButton(
                icon: Icon(getSocialIcon(p)),
                iconSize: 35,
                color: Colors.blueGrey,
                onPressed: () {},
              ),
            )
            .toList(),
      );
    default:
      return const SizedBox.shrink();
  }
}

IconData getIcon(String name) =>
    name == 'mail_outline' ? Icons.mail_outline : Icons.lock_outline;
IconData getSocialIcon(String p) => p == 'google'
    ? Icons.g_mobiledata
    : p == 'apple'
    ? Icons.apple
    : Icons.facebook;
void handleAction(String action, BuildContext context) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text("جاري تنفيذ: $action")));
}
