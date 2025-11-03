//
//  AddJournalEntryView.swift
//  Mood Journal
//
//  Created by Simarjeet Kaur on 30/10/25.
//

import SwiftUI

struct AddJournalEntryView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var animationsEnabled: Bool = false
    @State private var textInfo: String = ""
    @State private var ratingSelection : Int = 3
    var body: some View {
        VStack{
            closeButton
            heroSectionView
            textFieldView
            ratingPickerView
            Spacer()
        }
        .padding(18)
        .onAppear{
            animationsEnabled.toggle()
        }
    }
}

extension AddJournalEntryView{
    private var closeButton: some View{
        HStack{
            Spacer()
            Button{
                dismiss()
            }label:{
                Image(systemName: "xmark.app")
                    .font(.title)
            }
            .foregroundStyle(AppColorTheme.whiteColor)
        }
    }
    
    private var heroSectionView: some View{
        VStack(spacing:16){
            Image(systemName: "face.dashed.fill")
                .symbolRenderingMode(.palette)
                .foregroundStyle(AppColorTheme.accentColor,AppColorTheme.whiteColor)
                .font(.system(size: 52))
            
            Text("How do you feel today?")
                .font(CustomFont.titleNew)
                .padding(.bottom,16)
                .minimumScaleFactor(0.8)
                .lineLimit(1)
                .foregroundStyle(AppColorTheme.whiteColor)
            
            
        }
        .symbolEffect(.breathe, options: .repeat(2).speed(1.2), value: animationsEnabled
        )
    }
    private var textFieldView: some View{
        TextField("", text: $textInfo, prompt:Text("Details here ...")
            .foregroundStyle(AppColorTheme.whiteColor.opacity(0.5)),axis:.vertical)
    
        .foregroundStyle(AppColorTheme.whiteColor)
        .font(CustomFont.body)
        .fontWeight(.semibold)
        .padding()
        .lineLimit(8, reservesSpace: true)
        .background(AppColorTheme.secondaryBackgroundColor.opacity(0.5))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        
       
}
    
    private var  ratingPickerView: some View{
        HStack(spacing:16){
            Spacer()
            Text("Day Rating")
                .textCase(.uppercase)
                .bold()
                .font(CustomFont.callout)
            
            Menu {
                ForEach(HomeConstants.wellBeingRatingOptions,id:\.self){rating in
                    Button(String(rating)){
                        ratingSelection=rating
                    }
                    
                }
            } label: {
                Text(String(format:"%d/5",ratingSelection))
                    .padding(10)
                    .bold()
                    .background(){
                        RoundedRectangle(cornerRadius: 10).fill(AppColorTheme.backgroundColor)
                    }
            }

        }
        .padding(.top)
    }
    
}

#Preview {
    @Previewable @State var detentHeight : CGFloat = 0
    ZStack{
        AppColorTheme.secondaryBackgroundColor.opacity(0.6)
            .sheet(isPresented: .constant(true)){
                AddJournalEntryView()
                    .ignoresSafeArea()
                    .presentationDetents([.height(detentHeight)])
                    .presentationDragIndicator(.visible)
                    .presentationBackground(.ultraThinMaterial)
                    .readAndBind(to: $detentHeight)
                    .fixedSize(horizontal: false, vertical: true)
            }
    }
    
    
}
