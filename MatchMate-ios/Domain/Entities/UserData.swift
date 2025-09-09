//
//  UserData.swift
//  MatchMate-ios
//
//  Created by Pratap Eknath Abhang on 10/09/25.
//

struct UserData: Identifiable {
    let id: String
    let name: String
    let email: String
    let gender: String
    let location: String
    let dob: String
    let phone: String
    let picture: String
    let nat: String

    init(user: User) {
        self.id = user.login.uuid
        self.name = user.name.title+" "+user.name.first+" "+user.name.last
        self.email = user.email
        self.gender = user.gender
        self.location = user.location.city+", "+user.location.state+", "+user.location.country
        self.dob = String(user.dob.date.split(separator: "T")[0])
        self.phone = user.phone
        self.picture = user.picture.medium
        self.nat = user.nat
    }
}
