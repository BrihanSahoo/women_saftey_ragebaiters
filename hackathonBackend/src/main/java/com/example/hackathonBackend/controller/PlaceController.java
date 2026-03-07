package com.example.hackathonBackend.controller;


import com.example.hackathonBackend.services.GeoapifyApiService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/places")
public class PlaceController {
    @Autowired
    private GeoapifyApiService geoapifyApiService;


    @GetMapping("/nearby")
    public String nearbyHospital(
            @RequestParam double lon,
            @RequestParam double lat,
            @RequestParam String type
    ){
        System.out.println("Request received: " + type + " " + lat + " " + lon);
        return geoapifyApiService.findNearby(type,lat,lon);
    }
}
