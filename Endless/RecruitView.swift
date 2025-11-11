//
//  RecruitView.swift
//  Endless
//
//  Created by Seunghyun Bae on 10/14/25.
//

import SwiftUI

struct RecruitView: View {
//    func statCard(title: String, value: String, delay: Double) -> some View {
//        RoundedRectangle(cornerRadius: 20)
//            .fill(Color.white.opacity(0.04))
//            .overlay(
//                RoundedRectangle(cornerRadius: 20)
//                    .stroke(Color.white.opacity(0.08))
//            )
//            .overlay(
//                VStack(alignment: .leading, spacing: 8) {
//                    Text(title)
//                        .font(.caption)
//                        .foregroundStyle(.gray)
//                    Text(value)
//                        .font(.system(size: 28, weight: .heavy))
//                        .foregroundStyle(.white)
//                }
//                .padding(18)
//            )
//    }
    var body: some View {
        ScrollView{
            VStack(spacing: 20){
                //pfp
                HStack(spacing: 20){
                    Image("profile-photo")
                        .resizable()
                        .frame(width:80, height:80)
                        .clipShape(Circle())
                        .shadow(radius: 5)
                    Text("Henry Kiamilev")
                        .font(.title)
                        .bold()
                        .foregroundColor(.white)
                }
                //bio
                VStack(alignment: .leading){
                    HStack(spacing: 10) {
                        Image(systemName: "person.fill")
                            .foregroundStyle(.blue)
                        Text("Bio")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .foregroundColor(.white)
                    }
                    Text("Golfer at heart, always looking for a challenge. Passionate about golf and all things related.")
                        .foregroundColor(.white)
                }
                .padding(.horizontal)
//                //info
//                VStack(alignment: .leading){
//                    Text("Info")
//                        .font(.headline)
//                        .frame(maxWidth: .infinity, alignment: .leading)
//                        .foregroundColor(.white)
//                    
//                }
//                .padding(.horizontal)
                //academic profile
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 10) {
                        Image(systemName: "graduationcap")
                            .foregroundStyle(.blue)
                        Text("Academic Profile")
                            .font(.headline)
                            .fontWeight(.semibold)
                    }
                    HStack(alignment: .center, spacing: 10) {
                        VStack {
                            Text("GPA")
                                .font(.system(size: 12, weight: .light))
                            HStack {
                                Text("3.9")
                                    .font(.system(size: 20, weight: .bold))
                            }
                            .frame(width: 180, height: 30)
                            .background(Rectangle()
                                .foregroundColor(.white.opacity(0.2))
                                .cornerRadius(10))
                        }
                        VStack {
                            Text("SAT Score")
                                .font(.system(size: 12, weight: .light))
                            HStack {
                                Text("1560")
                                    .font(.system(size: 20, weight: .bold))
                            }
                            .frame(width: 180, height: 30)
                            .background(Rectangle()
                                .foregroundColor(.white.opacity(0.2))
                                .cornerRadius(10))
                        }
                    }
                    HStack(alignment: .center, spacing: 10) {
                        VStack {
                            Text("Height")
                                .font(.system(size: 12, weight: .light))
                            HStack {
                                Text("6 ft 2 in")
                                    .font(.system(size: 20, weight: .bold))
                            }
                            .frame(width: 180, height: 30)
                            .background(Rectangle()
                                .foregroundColor(.white.opacity(0.2))
                                .cornerRadius(10))
                        }
                        VStack {
                            Text("Graduation Year")
                                .font(.system(size: 12, weight: .light))
                            HStack {
                                Text("2026")
                                    .font(.system(size: 20, weight: .bold))
                            }
                            .frame(width: 180, height: 30)
                            .background(Rectangle()
                                .foregroundColor(.white.opacity(0.2))
                                .cornerRadius(10))
                        }
                    }
                }
                .padding()
                //performance stats
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 10) {
                        Image(systemName: "rosette")
                            .foregroundStyle(.blue)
                        Text("Performance Stats")
                            .font(.headline)
                            .fontWeight(.semibold)
                    }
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
                    .padding()
                    .background(Rectangle()
                        .foregroundColor(.white.opacity(0.2))
                        .cornerRadius(15))
                }
                .padding()
                //activity
                ZStack(alignment: .topTrailing) {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(LinearGradient(colors: [Color.blue.opacity(0.9), Color.purple.opacity(0.9)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .shadow(color: Color.black.opacity(0.25), radius: 12, x: 0, y: 8)

                    Circle()
                        .fill(Color.white.opacity(0.15))
                        .frame(width: 96, height: 96)
                        .padding(16)
                        .overlay(
                            Image(systemName: "rosette")
                                .foregroundStyle(Color.white.opacity(0.85))
                                .font(.system(size: 28, weight: .semibold))
                                .padding(16), alignment: .center
                        )

                    VStack(alignment: .leading, spacing: 10) {
                        HStack(spacing: 8) {
                            Image(systemName: "chart.line.uptrend.xyaxis")
                            Text("Coach Interest").font(.headline).bold()
                        }
                        Text("127")
                            .font(.system(size: 44, weight: .bold))
                        Text("profile views this month")
                            .font(.subheadline)
                            .opacity(0.9)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                }
                .padding()
            }
        }
        .background(.black)
    }
}

#Preview {
    RecruitView()
}
