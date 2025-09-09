//
//  User.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 09/09/25.
//

import Foundation

struct User : Codable {
    let name: Name
    let email: String
    let gender: String
    let location: LocationData
    let dob : DOB
    let phone: String
    let picture: Picture
    let login: LoginData
    let nat: String
}


struct LoginData : Codable {
    let uuid: String
}

struct Name: Codable {
    let title: String
    let first: String
    let last: String
}

struct LocationData: Codable {
    let city: String
    let state: String
    let country: String
}

struct DOB: Codable {
    let date: String
    let age: Int
}

struct Picture: Codable {
    let large: String
    let medium: String
    let thumbnail: String
}
