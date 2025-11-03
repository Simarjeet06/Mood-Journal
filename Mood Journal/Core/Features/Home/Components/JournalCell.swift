//
//  JournalCell.swift
//  Mood Journal
//
//  Created by Simarjeet Kaur on 29/10/25.
//

import SwiftUI

struct JournalCell: View {
    let journalEntry: JournalEntry
    var body: some View {
        VStack(alignment: .leading, spacing: 8){
           headerView
          journalContentView
           ratingView
        }
        .foregroundStyle(AppColorTheme.whiteColor)
        .padding()
        .background(AppColorTheme.secondaryBackgroundColor)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
extension JournalCell{
    private var ratingView: some View{
        Text(String(format:"%d/5",journalEntry.wellBeingRating))
            .font(CustomFont.caption)
            .padding(.horizontal,8)
            .padding(.vertical,4)
            .foregroundStyle(AppColorTheme.whiteColor)
            .overlay{
                RoundedRectangle(cornerRadius:6)
                    .stroke(AppColorTheme.secondaryTextColor,style: StrokeStyle(lineWidth: 1))
                    
            }
            .padding(.top,8)
            .bold()
    }
    private var journalContentView: some View{
        Text(journalEntry.content)
            .lineLimit(2)
    }
    
    private var showMoreView : some View{
        Button{
            
        } label:{
            Image(systemName: "ellipsis")
                .foregroundStyle(AppColorTheme.accentColor)
                .fontWeight(.semibold)
                .font(.title3)
        }
    }
    
    private var headerView: some View{
        HStack{
            Image(systemName: "calendar")
            Text(journalEntry.postDate.formattedAsDayMonthYear())
                .font(CustomFont.callout)
            Spacer()
           showMoreView
        }
    }
     
}
#Preview(traits: .sizeThatFitsLayout) {
    JournalCell(journalEntry: PreviewMockDataHelper.journalEntry)
        .padding()
}
