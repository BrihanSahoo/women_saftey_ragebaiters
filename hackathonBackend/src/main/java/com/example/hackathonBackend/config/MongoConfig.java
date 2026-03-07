package com.example.hackathonBackend.config;

import com.mongodb.client.MongoClient;
import com.mongodb.client.MongoClients;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import org.springframework.data.mongodb.core.MongoTemplate;
import org.springframework.data.mongodb.repository.config.EnableMongoRepositories;

@Configuration
@EnableMongoRepositories(basePackages = "com.example.hackathonBackend.repository")
public class MongoConfig {

    @Value("${MONGO_URL}")
    private String mongoUrl;

    @Bean
    public MongoClient mongoClient() {
        return MongoClients.create(
                mongoUrl
        );
    }

}
