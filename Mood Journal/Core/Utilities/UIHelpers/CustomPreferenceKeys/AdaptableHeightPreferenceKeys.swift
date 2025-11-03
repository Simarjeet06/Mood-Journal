//
//  AdaptableHeightPreferenceKeys.swift
//  Mood Journal
//
//  Created by Simarjeet Kaur on 01/11/25.
//

import Foundation
import SwiftUI

struct AdaptableHeightPreferenceKeys : PreferenceKey{
    static var defaultValue: CGFloat?
    
    static func reduce(value: inout CGFloat?, nextValue: () -> CGFloat?) {
        guard let nextValue=nextValue() else {return}
    }
    
    
    
    
}
