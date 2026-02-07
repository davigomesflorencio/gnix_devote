//
//  BlankView.swift
//  gnix_devote
//
//  Created by Davi Gomes Florencio on 06/02/26.
//

import SwiftUI

struct BlankView: View {
  var backgroundColor: Color
  var backgroundOpacity: Double
  
  var body: some View {
    VStack{
      Spacer()
    }
    .frame(minWidth: 0,maxWidth: .infinity,minHeight: 0,maxHeight: .infinity
           ,alignment: .center)
    .background(backgroundColor)
    .opacity(backgroundOpacity)
    .blendMode(.overlay)
    .edgesIgnoringSafeArea(.all)
  }
}

#Preview {
  BlankView(backgroundColor: Color.black, backgroundOpacity: 0.3)
    .background(BackgroundImageView())
    .background(backgroundGradient.ignoresSafeArea(.all))
}
