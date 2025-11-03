//
//  HomeView.swift
//  Mood Journal
//
//  Created by Simarjeet Kaur on 29/10/25.
//

import SwiftUI

struct HomeView: View {
    @State private var showSheet:Bool=false
    @State private var detentHeight : CGFloat = 0
    var body: some View {
        NavigationStack{
            ZStack{
                AppColorTheme.backgroundColor.ignoresSafeArea()
                mainContent
                .navigationTitle("Mood Scribbler")
                .toolbarBackground(AppColorTheme.secondaryBackgroundColor.opacity(0.5), for: .navigationBar)
                .toolbarBackgroundVisibility(.visible, for: .navigationBar)
                .toolbarColorScheme(.dark, for: .navigationBar)
                .toolbar{
                    addButton
                }
                
            }
            .sheet(isPresented: $showSheet) {
                sheetContentView
            }
        }
    }
}
extension HomeView{
    private var mainContent: some View{
        ScrollView{
            cells
        }
    }
    private var sheetContentView: some View{
        ZStack{
            AppColorTheme.secondaryBackgroundColor.opacity(0.6).ignoresSafeArea()
            AddJournalEntryView()
                .fixedSize(horizontal: false, vertical: true)
                .readAndBind(to: $detentHeight)
        }
        .presentationDragIndicator(.visible)
        .presentationDetents([.height(detentHeight)])
        .presentationBackground(.ultraThinMaterial)
        .preferredColorScheme(.dark)
    }
    private var cells: some View{
        LazyVStack(alignment: .leading,spacing:16) {
            ForEach(PreviewMockDataHelper.journalEntries){entry in
//                Text(entry.postDate.description)
                JournalCell(journalEntry:entry )
                    .foregroundColor(AppColorTheme.secondaryTextColor)
                
            }
            .padding(.horizontal,32)
            .padding(.vertical,10)
            
        }
    }
    
    private var addButton: some View{
        Button{
            showSheet.toggle()
        } label:{
            Image(systemName: "plus.app")
                .font(.system(size:18,weight:.semibold))
        }
    }
}
#Preview {
    HomeView()
}
