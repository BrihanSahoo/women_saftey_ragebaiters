package com.example.hackathonBackend.services;

import org.springframework.ai.chat.client.ChatClient;
import org.springframework.stereotype.Service;

@Service
public class OpenAIChatService {

    private final ChatClient chatClient;

    public OpenAIChatService(ChatClient.Builder builder) {
        this.chatClient = builder.build();
    }

    public String getResponse(String prompt) {

        String systemPrompt = """
        You are a helpful AI assistant designed for women safety.
        You should only provide answers related to women safety, emergency help,
        safety tips, legal help, harassment support, and protection guidance.

        Under no circumstances should you answer unrelated questions.
        If a question is not related to women safety, politely refuse.
        """;

        String response = chatClient
                .prompt()
                .system(systemPrompt)
                .user(prompt)
                .call()
                .content();

        return response;
    }
}