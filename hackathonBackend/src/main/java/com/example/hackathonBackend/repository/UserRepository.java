package com.example.hackathonBackend.repository;

import com.example.hackathonBackend.entity.UserEntity;
import org.springframework.data.mongodb.repository.MongoRepository;

public interface UserRepository extends MongoRepository<UserEntity,String> {
}
