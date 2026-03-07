package com.example.hackathonBackend.services;


import org.springframework.ai.chat.client.ChatClient;

import org.springframework.stereotype.Service;

@Service
public class OllamaChatService {

    private ChatClient chatClient;

    public OllamaChatService(ChatClient.Builder builder){
        this.chatClient=builder.build();
    }

    public String getResponse(String prompt){
        String response = this.chatClient.prompt(prompt).call().content();
        return response;
    }

}
