//
//  JournalEntry.swift
//  Mood Journal
//
//  Created by Simarjeet Kaur on 29/10/25.
//

import Foundation

struct JournalEntry : Identifiable{
    
    let id:String = UUID().uuidString
    let postDate : Date
    let content : String
    let wellBeingRating : Int
}
