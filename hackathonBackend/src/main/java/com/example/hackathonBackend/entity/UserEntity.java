package com.example.hackathonBackend.entity;


import org.springframework.data.annotation.Id;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.springframework.data.mongodb.core.mapping.Document;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Data
@NoArgsConstructor
@AllArgsConstructor

@Document(collection = "users")
public class UserEntity {
    @Id
    private String username;
    private String full_name;
    private String email;
    private String password;
    private String phNo;
    private List<String> friends=new ArrayList<>();
    private Map<String,String> emergencyNumber=new HashMap<>();


}
