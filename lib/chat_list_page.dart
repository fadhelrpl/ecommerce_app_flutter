import 'package:flutter/material.dart';
import 'package:ecommerce_app/chat_detail_page.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Messages',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        surfaceTintColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: 5,
        separatorBuilder: (_, __) =>
            const Divider(height: 1, color: Colors.grey),
        itemBuilder: (context, index) {
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 4,
            ),
            leading: CircleAvatar(
              radius: 26,
              backgroundImage: const AssetImage('assets/images/shop.jpg'),
              backgroundColor: Colors.grey[200],
            ),
            title: Text(
              index == 0 ? 'Seller' : 'Fashion Store ${index + 1}',
              style: TextStyle(
                fontWeight: index == 0 ? FontWeight.bold : FontWeight.w500,
                fontSize: 15,
                color: Colors.black,
              ),
            ),
            subtitle: Text(
              index == 0
                  ? 'Hello, how can I help you?'
                  : 'Your order has been shipped',
              style: TextStyle(
                fontWeight: index == 0 ? FontWeight.bold : FontWeight.normal,
                fontSize: 13,
                color: index == 0 ? Colors.black : Colors.grey[600],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${index + 1}h ago',
                  style: TextStyle(
                    color: index == 0 ? Colors.deepPurple : Colors.grey,
                    fontSize: 12,
                  ),
                ),
                if (index == 0)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Colors.deepPurple,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChatDetailPage()),
              );
            },
          );
        },
      ),
    );
  }
}