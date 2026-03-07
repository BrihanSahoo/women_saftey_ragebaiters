package com.example.hackathonBackend.services;


import com.example.hackathonBackend.entity.UserEntity;
import com.example.hackathonBackend.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
public class UserService {
    @Autowired
    private UserRepository userRepository;

    public UserEntity getUserByUsername(String username){
        return userRepository.findById(username).orElse(null);
    }

    public void savaUser(UserEntity user){
        userRepository.save(user);
    }

    public Map<String,String> getAllFriends(String username){
        UserEntity userInDB = userRepository.findById(username).orElse(null);
        if(userInDB==null) return null;
        return userInDB.getEmergencyNumber();
    }


    public ResponseEntity<?> addFriend(String username, String friendUsername){
        UserEntity user = userRepository.findById(username).orElse(null);
        if(user==null){
            return new ResponseEntity<>("No user found", HttpStatus.BAD_REQUEST);
        }

        UserEntity friend = userRepository.findById(friendUsername).orElse(null);
        if(friend==null) return new ResponseEntity<>("No user exists",HttpStatus.BAD_REQUEST);

        List<String> list = user.getFriends();
        if(list.contains(friendUsername)) return new ResponseEntity<>("Friend already exists..",HttpStatus.OK);

        Map<String,String> userMap = user.getEmergencyNumber();


        // Get details of friend
        String friendName = friend.getUsername();
        String friendNumber = friend.getPhNo();

        // Update the list and map
        userMap.put(friendName,friendNumber);
        list.add(friendUsername);

        // Set to user
        user.setFriends(list);
        user.setEmergencyNumber(userMap);


        //Save the user
        userRepository.save(user);
        return new ResponseEntity<>(list,HttpStatus.OK);
    }

    public ResponseEntity<?> deleteUser(UserEntity user){
        userRepository.delete(user);
        return new ResponseEntity<>("User deleted successfully",HttpStatus.OK);
    }

    public List<UserEntity> getAll(){
        return userRepository.findAll();
    }

}
