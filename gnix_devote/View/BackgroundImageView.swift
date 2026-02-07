//
//  BackgroundImageView.swift
//  gnix_devote
//
//  Created by Davi Gomes Florencio on 06/02/26.
//

import SwiftUI

struct BackgroundImageView: View {
    var body: some View {
        Image("rocket")
        .antialiased(true)
        .resizable()
        .scaledToFill()
        .ignoresSafeArea(.all)
    }
}

#Preview {
    BackgroundImageView()
}
