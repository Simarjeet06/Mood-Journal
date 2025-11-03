//
//  View.swift
//  Mood Journal
//
//  Created by Simarjeet Kaur on 01/11/25.
//

import Foundation
import SwiftUI

extension View{
    func readAndBind(to height:Binding<CGFloat>)-> some View{
        self.modifier(AdaptableHeightModifier(currHeight: height))
    }
}
