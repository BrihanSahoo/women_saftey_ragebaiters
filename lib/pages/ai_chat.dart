import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;

class AiChat extends StatefulWidget {
  final String roomId;
  final String username;

  const AiChat({super.key, required this.roomId, required this.username});

  @override
  State<AiChat> createState() => _AiChatState();
}

class _AiChatState extends State<AiChat> {
  final int hour = DateTime.now().hour;

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<Message> messages = [];

  bool _isLoading = false;

  bool get isDay => hour >= 6 && hour < 18;

  // ---------------- API CALL ----------------

  Future<String> sendPrompt(String prompt) async {
    final url = Uri.parse("http://10.0.2.2:8080/chat/openai");

    try {
      final response = await http
          .post(
            url,
            headers: {"Content-Type": "application/json"},
            body: jsonEncode({"prompt": prompt}),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        return response.body;
      } else {
        return "Server error: ${response.statusCode}";
      }
    } catch (e) {
      return "Connection failed: $e";
    }
  }

  // ---------------- SEND MESSAGE ----------------

  Future<void> _sendToAI() async {
    if (_controller.text.trim().isEmpty || _isLoading) return;

    final prompt = _controller.text.trim();

    // Show user message
    setState(() {
      _isLoading = true;

      messages.add(
        Message(
          text: prompt,
          date: DateTime.now(),
          isSentByMe: true,
        ),
      );
    });

    _controller.clear();
    _scrollToBottom();

    // Get AI reply
    final response = await sendPrompt(prompt);

    // Show AI message
    setState(() {
      _isLoading = false;

      messages.add(
        Message(
          text: response,
          date: DateTime.now(),
          isSentByMe: false,
        ),
      );
    });

    _scrollToBottom();
  }

  // ---------------- SCROLL ----------------

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 200), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF7F9FC),

      appBar: AppBar(
        elevation: 3,
        centerTitle: true,

        backgroundColor: isDay ? Colors.pink.shade400 : Colors.blue.shade800,

        title: Column(
          children: [
            const Text(
              "AI Saathi",
              style: TextStyle(
                fontSize: 22,
                fontFamily: "Header",
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 2),

            Text(
              _isLoading ? "Typing..." : "Online",
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xffFCE4EC), Color(0xffE3F2FD)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [
              // ---------------- CHAT LIST ----------------
              Expanded(
                child: GroupedListView<Message, DateTime>(
                  controller: _scrollController,

                  elements: messages,

                  reverse: true,

                  order: GroupedListOrder.DESC,

                  padding: const EdgeInsets.all(12),

                  groupBy: (message) => DateTime(
                    message.date.year,
                    message.date.month,
                    message.date.day,
                  ),

                  groupHeaderBuilder: (Message msg) => Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Text(
                        DateFormat('dd MMM yyyy').format(msg.date),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                  ),

                  // ---------------- MESSAGE BUBBLE ----------------
                  itemBuilder: (context, Message message) {
                    return Align(
                      alignment: message.isSentByMe
                          ? Alignment.centerRight
                          : Alignment.centerLeft,

                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 5),

                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),

                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.75,
                        ),

                        decoration: BoxDecoration(
                          gradient: message.isSentByMe
                              ? LinearGradient(
                                  colors: [
                                    Colors.blue.shade400,
                                    Colors.blue.shade600,
                                  ],
                                )
                              : null,

                          color: message.isSentByMe ? null : Colors.white,

                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(20),
                            topRight: const Radius.circular(20),
                            bottomLeft: Radius.circular(
                              message.isSentByMe ? 20 : 6,
                            ),
                            bottomRight: Radius.circular(
                              message.isSentByMe ? 6 : 20,
                            ),
                          ),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 6,
                            ),
                          ],
                        ),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              message.text,
                              style: TextStyle(
                                fontSize: 15,
                                height: 1.4,
                                color: message.isSentByMe
                                    ? Colors.white
                                    : Colors.black87,
                              ),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              message.time,
                              style: TextStyle(
                                fontSize: 11,
                                color: message.isSentByMe
                                    ? Colors.white70
                                    : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // ---------------- INPUT BAR ----------------
              Container(
                margin: const EdgeInsets.all(10),

                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.12),
                      blurRadius: 8,
                    ),
                  ],
                ),

                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,

                        textInputAction: TextInputAction.send,

                        onSubmitted: (_) => _sendToAI(),

                        decoration: const InputDecoration(
                          hintText: "Message AI Saathi...",
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),

                      child: CircleAvatar(
                        radius: 22,

                        backgroundColor:
                            (isDay
                                ? Colors.pink.shade400
                                : Colors.blue.shade800),

                        child: IconButton(
                          icon: const Icon(
                            Icons.send_rounded,
                            color: Colors.white,
                            size: 20,
                          ),

                          onPressed: _sendToAI,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- MESSAGE MODEL ----------------

class Message {
  final String text;
  final DateTime date;
  final bool isSentByMe;

  const Message({
    required this.text,
    required this.date,
    required this.isSentByMe,
  });

  String get time => DateFormat('hh:mm a').format(date);
}
