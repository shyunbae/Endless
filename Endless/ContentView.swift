//
//  ContentView.swift
//  Endless
//
//  Created by Seunghyun Bae on 10/14/25.
// Hi! This is Seunghyun. Have a great day!
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    var body: some View {
        TabView(selection:$selectedTab){
            Tab("Home",systemImage:"house",value:0){
                HomeView(tabSelection:$selectedTab)
            }
            Tab("Video",systemImage:"video",value:1){
                VideoView()
            }
            Tab("Record",systemImage:"plus",value:2){
                GolfSessionView()
            }
            Tab("Recruit",systemImage:"person.3",value:3){
                RecruitView()
            }
            Tab("Settings",systemImage:"gear",value:4){
                SettingsView()
            }
        }
        .tint(.gray)
    }
}

#Preview {
    ContentView()
}
