//
//  Screen3View.swift
//  SwiftUIBackNav
//
//  Created by Ishan Malviya on 05/09/25.
//

import SwiftUI

struct Screen3View: View {
    @EnvironmentObject var navigationHelper: NavigationHelper
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            Text("Screen 3")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            NavigationLink(destination: Screen4View().environmentObject(navigationHelper)) {
                Text("Go to Next Screen")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 30)
                    .padding(.vertical, 15)
                    .background(Color.orange)
                    .cornerRadius(12)
            }
            
            Spacer()
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct Screen3View_Previews: PreviewProvider {
    static var previews: some View {
        Screen3View()
    }
}
