package com.example.hackathonBackend.controller;


import com.example.hackathonBackend.dto.AddFriendsDto;
import com.example.hackathonBackend.dto.DeleteUserDto;
import com.example.hackathonBackend.dto.LoginRequestDto;
import com.example.hackathonBackend.dto.SigninRequestDto;
import com.example.hackathonBackend.entity.UserEntity;
import com.example.hackathonBackend.services.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/user")
public class UserController {
    @Autowired
    private UserService userService;


    @GetMapping("/sos")
    public ResponseEntity<?> sosEmergency(){

        return new ResponseEntity<>("SOS sent",HttpStatus.OK);
    }


    @GetMapping("/{username}")
    public ResponseEntity<?> getUser(@PathVariable String username){
        UserEntity userInDb =  userService.getUserByUsername(username);
        if(userInDb==null){
            return new ResponseEntity<>("No user found",HttpStatus.BAD_REQUEST);
        }
        return new ResponseEntity<>(userInDb,HttpStatus.OK);
    }

    @GetMapping("/friends/{username}")
    public ResponseEntity<?> getAllFriends(@PathVariable String username){
        Map<String,String> map = userService.getAllFriends(username);
        if(map==null) return new ResponseEntity<>("NO friends.",HttpStatus.BAD_REQUEST);
        return new ResponseEntity<>(map,HttpStatus.OK);
    }

    @PostMapping("/login")
    public ResponseEntity<?> loginUser(@RequestBody LoginRequestDto user){
        UserEntity userEx = userService.getUserByUsername(user.getUsername());
        if(userEx==null) return new ResponseEntity<>("No user found",HttpStatus.BAD_REQUEST);
        if(!userEx.getPassword().equals(user.getPassword())) return new ResponseEntity<>("Password not matched",HttpStatus.BAD_REQUEST);
        return new ResponseEntity<>("Welcome user",HttpStatus.OK);
    }

    @PostMapping("/save")
    public ResponseEntity<?> saveUser(@RequestBody SigninRequestDto user){

        UserEntity userEx = userService.getUserByUsername(user.getUsername());
        if(userEx!=null){
            return new ResponseEntity<>("Username already exists", HttpStatus.BAD_REQUEST);
        }
        List<String> list = new ArrayList<>();
        UserEntity userInDB = new UserEntity();
        userInDB.setFull_name(user.getFull_name());
        userInDB.setUsername(user.getUsername());
        userInDB.setEmail(user.getEmail());
        userInDB.setPassword(user.getPassword());
        userInDB.setPhNo(user.getPhoneNumber());
        userInDB.setFriends(list);
        userService.savaUser(userInDB);
        return new ResponseEntity<>("User saved successfully",HttpStatus.OK);
    }

    @PostMapping("/delete")
    public ResponseEntity<?> deleteUser(@RequestBody DeleteUserDto user){
        UserEntity userInDB = userService.getUserByUsername(user.getUsername());
        if(userInDB==null){
            return new ResponseEntity<>("No user found",HttpStatus.BAD_REQUEST);
        }
        if(!userInDB.getPassword().equals(user.getPassword())) return new ResponseEntity<>("Password not matched",HttpStatus.BAD_REQUEST);
        return userService.deleteUser(userInDB);
    }

    @PostMapping("/addfriends")
    public ResponseEntity<?> addFriends(@RequestBody AddFriendsDto addFriendsDto){
           return userService.addFriend(addFriendsDto.getUsername(), addFriendsDto.getFriendUsername());
    }


    @GetMapping("/all")
    public ResponseEntity<?> getAll(){
        return new ResponseEntity<>(userService.getAll(),HttpStatus.OK);
    }
}
