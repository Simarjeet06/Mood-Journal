//
//  Date.swift
//  Mood Journal
//
//  Created by Simarjeet Kaur on 29/10/25.
//

import Foundation

extension Date{
     func formattedAsDayMonthYear() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "dd MMMM yyyy"
        return dateFormatter.string(from: self)
    }
}
