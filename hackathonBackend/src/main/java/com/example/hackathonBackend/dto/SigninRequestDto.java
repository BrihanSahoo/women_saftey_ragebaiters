package com.example.hackathonBackend.dto;


import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class SigninRequestDto {
    private String full_name;
    private String username;
    private String email;
    private String password;
    private String phoneNumber;
}
