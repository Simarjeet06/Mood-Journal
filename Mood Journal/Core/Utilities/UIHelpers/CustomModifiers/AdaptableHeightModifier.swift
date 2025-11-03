//
//  AdaptableHeightModifier.swift
//  Mood Journal
//
//  Created by Simarjeet Kaur on 01/11/25.
//

import Foundation
import SwiftUI

struct AdaptableHeightModifier : ViewModifier{
    @Binding  var currHeight: CGFloat
    
    private var sizeView: some View{
        GeometryReader { geometry in
            Color.clear
                .preference(key: AdaptableHeightPreferenceKeys.self, value: geometry.size.height)
        }
    }
    func body(content: Content) -> some View {
        content
            .background(sizeView)
            .onPreferenceChange(AdaptableHeightPreferenceKeys.self){ height in
                if let height{
                    currHeight=height
                    
                }
            }
    }
}
