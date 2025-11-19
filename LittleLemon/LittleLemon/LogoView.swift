//
//  LogoView.swift
//  LittleLemon
//
//  Created by STUDENT on 11/19/25.
//

import SwiftUI

struct LogoView: View {
    var size: CGFloat = 64
    var body: some View {
        HStack(spacing: 12) {
            Image("LittleLemonLogo") // Provide asset in Assets.xcassets
                .resizable()
                .scaledToFit()
                .frame(width: size, height: size)
                .accessibilityHidden(true)
            Text("LITTLE LEMON")
                .font(.system(.title, design: .serif).weight(.heavy))
                .kerning(2)
                .foregroundColor(.primary)
                .accessibilityLabel("Little Lemon")
        }
        .padding(.vertical, 16)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
