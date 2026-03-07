package com.example.hackathonBackend.controller;

import com.example.hackathonBackend.dto.ChatRequest;
import com.example.hackathonBackend.services.OpenAIChatService;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/chat")
public class ChatController {

    private final OpenAIChatService openAIChatService;

    public ChatController(OpenAIChatService openAIChatService) {
        this.openAIChatService = openAIChatService;
    }

    @PostMapping("/openai")
    public ResponseEntity<String> openaiResponse(@RequestBody ChatRequest chatRequest) {

        String response = openAIChatService.getResponse(chatRequest.getPrompt());

        return new ResponseEntity<>(response, HttpStatus.OK);
    }
}