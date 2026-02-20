import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.grey[50],
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 1,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'History',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
          bottom: const TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: [
              Tab(text: 'Security Logs'),
              Tab(text: 'Notification History'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildSecurityHistory(),
            _buildNotificationHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildSecurityHistory() {
    final securityEvents = [
      {
        'title': 'Phone Scan Completed',
        'description': 'Full system scan - No threats detected',
        'time': '2 hours ago',
        'icon': Icons.check_circle,
        'color': Colors.green,
      },
      {
        'title': 'Password Changed',
        'description': 'Gmail password updated successfully',
        'time': '1 day ago',
        'icon': Icons.lock,
        'color': Colors.blue,
      },
      {
        'title': 'Suspicious Link Blocked',
        'description': 'Phishing attempt prevented',
        'time': '2 days ago',
        'icon': Icons.block,
        'color': Colors.red,
      },
      {
        'title': 'App Permission Denied',
        'description': 'Blocked camera access for unknown app',
        'time': '3 days ago',
        'icon': Icons.security,
        'color': Colors.orange,
      },
      {
        'title': 'Login from New Device',
        'description': 'Verified login from Windows PC',
        'time': '5 days ago',
        'icon': Icons.devices,
        'color': Colors.purple,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: securityEvents.length,
      itemBuilder: (context, index) {
        final event = securityEvents[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: event['color'] as Color,
              child: Icon(
                event['icon'] as IconData,
                color: Colors.white,
              ),
            ),
            title: Text(
              event['title'] as String,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                event['description'] as String,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                ),
              ),
            ),
            trailing: Text(
              event['time'] as String,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 12,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNotificationHistory() {
    final notifications = [
      {
        'title': 'WhatsApp',
        'sender': 'Mom',
        'message': 'Don\'t forget to call me tonight!',
        'time': '5 min ago',
        'icon': Icons.chat,
        'color': Colors.green,
      },
      {
        'title': 'SMS',
        'sender': '+1 234-567-8900',
        'message': 'Your OTP is 123456. Valid for 10 minutes.',
        'time': '15 min ago',
        'icon': Icons.message,
        'color': Colors.blue,
      },
      {
        'title': 'Instagram',
        'sender': '@friend_username',
        'message': 'Loved your recent post! 😍',
        'time': '1 hour ago',
        'icon': Icons.camera_alt,
        'color': Colors.purple,
      },
      {
        'title': 'WhatsApp',
        'sender': 'Work Group',
        'message': 'Meeting scheduled for tomorrow at 10 AM',
        'time': '2 hours ago',
        'icon': Icons.chat,
        'color': Colors.green,
      },
      {
        'title': 'SMS',
        'sender': 'Bank Alert',
        'message': 'Your account has been credited with \$500',
        'time': '3 hours ago',
        'icon': Icons.message,
        'color': Colors.blue,
      },
      {
        'title': 'Instagram',
        'sender': '@john_doe',
        'message': 'Started following you',
        'time': '5 hours ago',
        'icon': Icons.camera_alt,
        'color': Colors.purple,
      },
      {
        'title': 'WhatsApp',
        'sender': 'Dad',
        'message': 'Can you pick up groceries on your way home?',
        'time': '1 day ago',
        'icon': Icons.chat,
        'color': Colors.green,
      },
      {
        'title': 'SMS',
        'sender': 'Delivery Service',
        'message': 'Your package will arrive today between 2-4 PM',
        'time': '1 day ago',
        'icon': Icons.message,
        'color': Colors.blue,
      },
      {
        'title': 'Instagram',
        'sender': '@travel_page',
        'message': 'Check out these amazing destinations!',
        'time': '2 days ago',
        'icon': Icons.camera_alt,
        'color': Colors.purple,
      },
      {
        'title': 'WhatsApp',
        'sender': 'Best Friend',
        'message': 'Want to grab coffee this weekend?',
        'time': '2 days ago',
        'icon': Icons.chat,
        'color': Colors.green,
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notifications.length,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: notification['color'] as Color,
              child: Icon(
                notification['icon'] as IconData,
                color: Colors.white,
              ),
            ),
            title: Row(
              children: [
                Text(
                  notification['title'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '• ${notification['sender']}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                notification['message'] as String,
                style: TextStyle(
                  color: Colors.grey[700],
                  fontSize: 14,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            trailing: Text(
              notification['time'] as String,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 11,
              ),
            ),
          ),
        );
      },
    );
  }
}
