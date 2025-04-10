import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../../utils/constants/colors.dart';

class ChatbotView extends StatelessWidget {
  ChatbotView({super.key}) {
    _sendInitialMessage();
  }

  final TextEditingController messageController = TextEditingController();
  final RxList<Map<String, dynamic>> messages = <Map<String, dynamic>>[].obs;
  final RxBool isLoading = false.obs;
  final ScrollController _scrollController = ScrollController(); // Added ScrollController

  void _sendInitialMessage() async {
    await Future.delayed(Duration.zero);
    await sendMessage("ሰላም, bot!", isInitial: true);
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> sendMessage(String message, {bool isInitial = false, String? buttonTitle}) async {
    if (message.isEmpty) return;

    if (!isLoading.value) {
      messages.add({
        'text': buttonTitle ?? message,
        'isUser': true
      });
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom()); // Scroll after adding user message
    }
    if (!isInitial) messageController.clear();
    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse('http://192.168.1.174:5005/webhooks/rest/webhook'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'sender': 'user1',
          'message': message,
        }),
      );

      if (response.statusCode == 200) {
        final List<dynamic> botResponses = jsonDecode(response.body);

        for (var botResponse in botResponses) {
          if (botResponse['text'] != null) {
            messages.add({
              'text': botResponse['text'],
              'isUser': false,
              'buttons': botResponse['buttons'],
            });
          }
          if (botResponse['image'] != null) {
            messages.add({
              'image': botResponse['image'],
              'isUser': false,
            });
          }
        }
        WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom()); // Scroll after adding bot responses
      } else {
        messages.add({
          'text': 'Sorry, I couldn\'t connect to the server. Please try again.',
          'isUser': false,
        });
        WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
      }
    } catch (e) {
      messages.add({
        'text': 'Oops! Something went wrong. Please try again later.',
        'isUser': false,
      });
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        title: Text(
          'MOJ Ethiopia Chatbot',
          style: TextStyle(color: TColors.primary),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Container(
                padding: EdgeInsets.all(screenWidth * 0.04),
                child: Obx(
                      () => ListView.builder(
                    controller: _scrollController, // Attach ScrollController
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final message = messages[index];
                      return Align(
                        alignment: message['isUser']
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: ChatBubble(
                          message: message,
                          onButtonPressed: (title) => sendMessage(title, buttonTitle: title),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04,
                vertical: screenHeight * 0.02,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: InputDecoration(
                        hintText: 'Ask me anything...',
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          vertical: screenHeight * 0.015,
                          horizontal: screenWidth * 0.04,
                        ),
                      ),
                      onSubmitted: (value) => sendMessage(value),
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.03),
                  Obx(
                        () => FloatingActionButton(
                      onPressed: isLoading.value
                          ? null
                          : () => sendMessage(messageController.text),
                      backgroundColor: TColors.primary,
                      mini: true,
                      child: isLoading.value
                          ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                          : const Icon(Iconsax.send_14, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final Map<String, dynamic> message;
  final Function(String) onButtonPressed;

  const ChatBubble({
    Key? key,
    required this.message,
    required this.onButtonPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isUser = message['isUser'] ?? false;

    return Container(
      margin: EdgeInsets.symmetric(vertical: screenWidth * 0.015),
      child: Column(
        crossAxisAlignment:
        isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (message['text'] != null)
            Container(
              constraints: BoxConstraints(maxWidth: screenWidth * 0.7),
              padding: EdgeInsets.symmetric(
                vertical: screenWidth * 0.03,
                horizontal: screenWidth * 0.04,
              ),
              decoration: BoxDecoration(
                color: isUser ? TColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                message['text'],
                style: TextStyle(
                  color: isUser ? Colors.white : Colors.black87,
                  fontSize: screenWidth * 0.04,
                ),
              ),
            ),
          if (message['image'] != null)
            Padding(
              padding: EdgeInsets.only(top: screenWidth * 0.02),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  message['image'],
                  width: screenWidth * 0.6,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return SizedBox(
                      width: screenWidth * 0.6,
                      height: screenWidth * 0.4,
                      child: Center(child: CircularProgressIndicator()),
                    );
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: screenWidth * 0.6,
                      height: screenWidth * 0.4,
                      color: Colors.grey[200],
                      child: Center(
                        child: Text(
                          'Image failed to load',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          if (message['buttons'] != null && message['buttons'].isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: screenWidth * 0.02),
              child: Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: (message['buttons'] as List).map((button) {
                  return ElevatedButton(
                    onPressed: () {
                      onButtonPressed(button['title']);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: TColors.primary.withOpacity(0.1),
                      foregroundColor: TColors.secondary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.03,
                        vertical: screenWidth * 0.02,
                      ),
                    ),
                    child: Text(
                      button['title'],
                      style: TextStyle(fontSize: screenWidth * 0.035),
                    ),
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }
}