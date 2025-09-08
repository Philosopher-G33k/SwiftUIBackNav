//
//  Screen5View.swift
//  SwiftUIBackNav
//
//  Created by Ishan Malviya on 05/09/25.
//

import SwiftUI

struct Screen5View: View {
    @EnvironmentObject var navigationHelper: NavigationHelper
    
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
            
            Text("Screen 5")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            Text("Final Screen")
                .font(.title2)
                .foregroundColor(.secondary)
            
            VStack(spacing: 15) {
                Text("Pop to Previous Screens:")
                    .font(.headline)
                    .padding(.top, 20)
                
                Button(action: {
                    navigationHelper.popToScreen(1)
                }) {
                    Text("Pop to Screen 1")
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 25)
                        .padding(.vertical, 12)
                        .background(Color.blue)
                        .cornerRadius(8)
                }
                
                Button(action: {
                    navigationHelper.popToScreen(2)
                }) {
                    Text("Pop to Screen 2")
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 25)
                        .padding(.vertical, 12)
                        .background(Color.green)
                        .cornerRadius(8)
                }
                
                Button(action: {
                    navigationHelper.popToScreen(3)
                }) {
                    Text("Pop to Screen 3")
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 25)
                        .padding(.vertical, 12)
                        .background(Color.orange)
                        .cornerRadius(8)
                }
                
                Button(action: {
                    navigationHelper.popToScreen(4)
                }) {
                    Text("Pop to Screen 4")
                        .font(.subheadline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 25)
                        .padding(.vertical, 12)
                        .background(Color.purple)
                        .cornerRadius(8)
                }
            }
            
            Spacer()
        }
        .navigationTitle("Fifth Screen")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct Screen5View_Previews: PreviewProvider {
    static var previews: some View {
        Screen5View()
    }
}
