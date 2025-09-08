//
//  Screen1View.swift
//  SwiftUIBackNav
//
//  Created by Ishan Malviya on 05/09/25.
//

import SwiftUI

struct Screen1View: View {
    @EnvironmentObject var navigationHelper: NavigationHelper
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            Text("Screen 1")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            NavigationLink(destination: Screen2View().environmentObject(navigationHelper)) {
                Text("Go to Next Screen")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 30)
                    .padding(.vertical, 15)
                    .background(Color.blue)
                    .cornerRadius(12)
            }
            
            Spacer()
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct Screen1View_Previews: PreviewProvider {
    static var previews: some View {
        Screen1View()
    }
}
