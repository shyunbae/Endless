//
//  HomeView.swift
//  Endless
//
//  Created by Seunghyun Bae on 10/15/25.
//

import SwiftUI
import AVKit

struct HomeView: View {
    @Binding var tabSelection: Int
    let p1 = AVPlayer(url: Bundle.main.url(forResource: "swing-1", withExtension: "mp4")!)
    let p2 = AVPlayer(url: Bundle.main.url(forResource: "swing-2", withExtension: "mp4")!)
    let p3 = AVPlayer(url: Bundle.main.url(forResource: "swing-3", withExtension: "mp4")!)
    var body: some View {
        NavigationStack {
            ScrollView{
                //Everything
                VStack(alignment: .leading){
                    //Welcome back
                    HStack{
                        VStack(alignment: .leading, spacing: 5){
                            Text("Welcome back, Will")
                                .foregroundColor(.white)
                                .bold()
                                .font(.system(size: 20))
                            Text("Wednesday, October 15")
                                .foregroundColor(Color(.white).opacity(0.7))
                                .bold()
                                .font(.system(size: 13))
                        }
                        Spacer()
                        Image("profile-photo")
                            .resizable()
                            .frame(width: 40, height: 40)
                            .clipShape(Circle())
                            .padding(.trailing)
                    }
                    .padding([.leading,.trailing,.bottom], 20)
                    
                    //Quick Actions
                    VStack(alignment:.leading,spacing:10){
                        Text("Quick Actions")
                            .foregroundColor(.white)
                            .font(.system(size:15))
                        HStack(alignment: .center){
                            //Today's Drills
                            NavigationLink(destination: Text("Today's Drills")){
                                VStack(alignment:.center, spacing:2){
                                    Image(systemName:"clipboard")
                                        .foregroundColor(.white)
                                        .font(.system(size: 30))
                                        .frame(width: 50, height: 50)
                                    Text("Today's Drills")
                                        .foregroundColor(.white)
                                        .font(.system(size: 13))
                                    Text("3 remaining")
                                        .foregroundColor(.white.opacity(0.6))
                                        .font(.system(size: 11))
                                }
                                .frame(width: 120, height: 120)
                                .background(Rectangle()
                                    .foregroundColor(.white.opacity(0.2))
                                    .cornerRadius(15))
                            }
                            //Last Session
                            NavigationLink(destination: Text("Last Session")){
                                VStack(alignment:.center, spacing:2){
                                    Image(systemName:"clock")
                                        .foregroundColor(.white)
                                        .font(.system(size: 30))
                                        .frame(width: 50, height: 50)
                                    Text("Last Session")
                                        .foregroundColor(.white)
                                        .font(.system(size: 13))
                                    Text("2 days ago")
                                        .foregroundColor(.white.opacity(0.6))
                                        .font(.system(size: 11))
                                }
                                .frame(width: 120, height: 120)
                                .background(Rectangle()
                                    .foregroundColor(.white.opacity(0.2))
                                    .cornerRadius(15))
                            }
                            //Recruit Views
                            NavigationLink(destination: Text("Recruit Views")){
                                VStack(alignment:.center, spacing:2){
                                    Image(systemName:"eye")
                                        .foregroundColor(.white)
                                        .font(.system(size: 25))
                                        .frame(width: 50, height: 50)
                                    Text("Recruit Views")
                                        .foregroundColor(.white)
                                        .font(.system(size: 13))
                                    Text("5 coaches")
                                        .foregroundColor(.white.opacity(0.6))
                                        .font(.system(size: 11))
                                }
                                .frame(width: 120, height: 120)
                                .background(Rectangle()
                                    .foregroundColor(.white.opacity(0.2))
                                    .cornerRadius(15))
                            }
                        }
                    }
                    .padding([.leading,.trailing,.bottom], 20)
                    
                    //Plays of the Week
                    VStack(alignment:.leading, spacing:5){
                        Text("Plays of the Week")
                            .foregroundColor(.white)
                            .font(.system(size: 15))
                        //Videos
                        ScrollView(.horizontal){
                            HStack(spacing:0){
                                ZStack(alignment:.bottomTrailing){
                                    VideoPlayer(player:p1)
                                        .frame(width:200, height:200)
                                        .containerRelativeFrame(.horizontal,alignment:.center)
                                    VStack(alignment:.leading){
                                        Text("Henry Kiamilev")
                                            .foregroundColor(.white)
                                            .font(.system(size:15))
                                            .padding(.bottom,0.5)
                                        Text("Class of 2025")
                                            .foregroundColor(.white.opacity(0.8))
                                            .font(.system(size:12))
                                        Text("San Diego, CA")
                                            .foregroundColor(.white.opacity(0.8))
                                            .font(.system(size:12))
                                    }
                                    .padding(8)
                                    .background(Rectangle()
                                        .foregroundColor(.black.opacity(0.6))
                                        .cornerRadius(10))
                                }
                                ZStack(alignment:.bottomTrailing){
                                    VideoPlayer(player:p2)
                                        .frame(width:200, height:200)
                                        .containerRelativeFrame(.horizontal,alignment:.center)
                                    VStack(alignment:.leading){
                                        Text("Seunghyun Bae")
                                            .foregroundColor(.white)
                                            .font(.system(size:15))
                                            .padding(.bottom,0.5)
                                        Text("Class of 2023")
                                            .foregroundColor(.white.opacity(0.8))
                                            .font(.system(size:12))
                                        Text("Singapore, SG")
                                            .foregroundColor(.white.opacity(0.8))
                                            .font(.system(size:12))
                                    }
                                    .padding(8)
                                    .background(Rectangle()
                                        .foregroundColor(.black.opacity(0.6))
                                        .cornerRadius(10))
                                }
                                ZStack(alignment:.bottomTrailing){
                                    VideoPlayer(player:p3)
                                        .frame(width:200, height:200)
                                        .containerRelativeFrame(.horizontal,alignment:.center)
                                    VStack(alignment:.leading){
                                        Text("Will Mirhashemi")
                                            .foregroundColor(.white)
                                            .font(.system(size:15))
                                            .padding(.bottom,0.5)
                                        Text("Class of 2025")
                                            .foregroundColor(.white.opacity(0.8))
                                            .font(.system(size:12))
                                        Text("San Diego, CA")
                                            .foregroundColor(.white.opacity(0.8))
                                            .font(.system(size:12))
                                    }
                                    .padding(8)
                                    .background(Rectangle()
                                        .foregroundColor(.black.opacity(0.6))
                                        .cornerRadius(10))
                                }
                            }
                        }
                        .scrollTargetLayout()
                        .scrollTargetBehavior(.paging)
                        .scrollBounceBehavior(.basedOnSize)
                    }
                    .padding([.leading,.trailing,.bottom], 20)
                    
                    //Recent Sessions
                    VStack(alignment:.leading,spacing:10){
                        Text("Recent Sessions")
                            .foregroundColor(.white)
                            .font(.system(size: 15))
                        HStack{
                            //Recent #1
                            Button {
                                tabSelection = 1
                            } label: {
                                ZStack{
                                    Image("Recent-2")
                                        .resizable()
                                        .frame(width: 120, height: 120)
                                        .cornerRadius(15)
                                    VStack(alignment:.center, spacing:3){
                                        Text("Oakmont CC")
                                            .foregroundColor(.white)
                                            .font(.system(size: 16).bold())
                                        Text("09/20/25")
                                            .foregroundColor(.white.opacity(0.7))
                                            .font(.system(size: 12).bold())
                                    }
                                }
                            }
                            //Recent #2
                            Button {
                                tabSelection = 1
                            } label: {
                                ZStack{
                                    Image("Recent-3")
                                        .resizable()
                                        .frame(width: 120, height: 120)
                                        .cornerRadius(15)
                                    VStack(alignment:.center, spacing:3){
                                        Text("Pebble Beach")
                                            .foregroundColor(.white)
                                            .font(.system(size: 16).bold())
                                        Text("09/30/25")
                                            .foregroundColor(.white.opacity(0.7))
                                            .font(.system(size: 12).bold())
                                    }
                                }
                            }
                            
                            //Recent #3
                            Button {
                                tabSelection = 1
                            } label: {
                                ZStack{
                                    Image("Recent-1")
                                        .resizable()
                                        .frame(width: 120, height: 120)
                                        .cornerRadius(15)
                                    VStack(alignment:.center, spacing:3){
                                        Text("Del Mar")
                                            .foregroundColor(.white)
                                            .font(.system(size: 16).bold())
                                        Text("10/08/25")
                                            .foregroundColor(.white.opacity(0.7))
                                            .font(.system(size: 12).bold())
                                    }
                                }
                            }
                            
                        }
                    }
                    .padding([.leading,.trailing,.bottom], 20)
                    
                    //Performance Snapshot
                    VStack(alignment:.leading, spacing:15){
                        Text("Performance Snapshot")
                            .foregroundColor(.white)
                            .font(.system(size: 15))
                        HStack(alignment:.center, spacing:30){
                            //Avg Score
                            VStack(alignment:.center, spacing:3){
                                Text("71.3")
                                    .foregroundColor(.white)
                                    .font(.system(size:20,weight:.bold))
                                Text("Avg Score")
                                    .foregroundColor(.white.opacity(0.6))
                                    .font(.system(size:10))
                            }
                            //Improvement
                            VStack(alignment:.center, spacing:3){
                                Text("+2.1%")
                                    .foregroundColor(.green)
                                    .font(.system(size:20,weight:.bold))
                                Text("Improvement")
                                    .foregroundColor(.white.opacity(0.6))
                                    .font(.system(size:10))
                            }
                            //Putts/Round
                            VStack(alignment:.center, spacing:3){
                                Text("28.4")
                                    .foregroundColor(.white)
                                    .font(.system(size:20,weight:.bold))
                                Text("Putts/Round")
                                    .foregroundColor(.white.opacity(0.6))
                                    .font(.system(size:10))
                            }
                            //FIR
                            VStack(alignment:.center, spacing:3){
                                Text("63%")
                                    .foregroundColor(.white)
                                    .font(.system(size:20,weight:.bold))
                                Text("FIR")
                                    .foregroundColor(.white.opacity(0.6))
                                    .font(.system(size:10))
                            }
                            
                        }
                        .frame(maxWidth:.infinity)
                        
                    }
                    .padding()
                    .background(Rectangle()
                        .foregroundColor(.white.opacity(0.2))
                        .cornerRadius(15))
                    .padding([.leading,.trailing,.bottom], 20)
                }
            }
            .background(.black)
            .scrollBounceBehavior(.basedOnSize)
        }
    }
}

#Preview {
    HomeView(tabSelection: .constant(0))
}
