//
//  SettingsView.swift
//  Endless
//
//  Created by Seunghyun Bae on 10/14/25.
//
//
//import SwiftUI
//
//struct SettingsView: View {
//    var body: some View {
//        ScrollView{
//            
//        }
//        .background(.black)
//    }
//}
//
//#Preview {
//    SettingsView()
//}


import SwiftUI



struct SettingsView: View {

//    @StateObject private var bagStore = BagStore()

    @State private var showingAddClub = false



    let account: [(String, String, String)] = [

        ("person","Personal Details","Name, email, profile"),

        ("shield","Account Privacy","Profile visibility, data sharing"),

        ("lock","Account Center","Security and login settings")

    ]

    let preferences: [(String, String, String)] = [

        ("bell","Notifications","Push, email, SMS alerts"),

        ("archivebox","Archive Videos","Manage archived content")

    ]

    let billing: [(String, String, String)] = [

        ("creditcard","Subscriptions / Payment","Manage billing and plans")

    ]



    var body: some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 16) {

                header

                section(title: "Account", items: account)

                section(title: "Preferences", items: preferences)

                section(title: "Billing", items: billing)

                yourBag

                appInfo

            }

            .padding(.horizontal, 16)

            .padding(.bottom, 24)

        }

        .background(LinearGradient(gradient: Gradient(colors: [Color.black, Color(.sRGB, red: 0.05, green: 0.05, blue: 0.07, opacity: 1)]), startPoint: .topLeading, endPoint: .bottomTrailing).ignoresSafeArea())

    }



    var header: some View {

        VStack(alignment: .leading, spacing: 4) {

            Text("Settings").font(.system(size: 28, weight: .semibold))

            Text("Manage your account and preferences").foregroundStyle(.gray).font(.footnote)

        }

    }



    func section(title: String, items: [(String,String,String)]) -> some View {

        VStack(alignment: .leading, spacing: 10) {

            Text(title.uppercased()).font(.caption).fontWeight(.semibold).foregroundStyle(.gray)

            VStack(spacing: 10) {

                ForEach(items, id: \.0) { item in

                    NavigationLink {

                        Text("\(item.1)").padding()

                    } label: {

                        HStack(spacing: 12) {

                            Circle().fill(Color.white.opacity(0.08)).frame(width: 40, height: 40)

                                .overlay(Image(systemName: item.0).foregroundStyle(.gray))

                            VStack(alignment: .leading) {

                                Text(item.1).font(.subheadline).fontWeight(.medium)

                                Text(item.2).font(.caption).foregroundStyle(.gray).lineLimit(1)

                            }

                            Spacer()

                            Image(systemName: "chevron.right").foregroundStyle(.gray)

                        }

                        .padding(12)

                        .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 14))

                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.white.opacity(0.08)))

                    }.buttonStyle(.plain)

                }

            }

        }

    }



    var yourBag: some View {

        VStack(alignment: .leading, spacing: 8) {

            Text("Your Bag".uppercased()).font(.caption).fontWeight(.semibold).foregroundStyle(.gray)

            ZStack {

                RoundedRectangle(cornerRadius: 16).fill(Color.white.opacity(0.06))

                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.white.opacity(0.08)))

                VStack(spacing: 12) {

                    HStack {

                        HStack(spacing: 12) {

                            Circle().fill(Color.white.opacity(0.08)).frame(width: 48, height: 48)

                                .overlay(Image(systemName: "briefcase").foregroundStyle(.gray))

                            VStack(alignment: .leading) {

                                Text("Configure Bag").font(.subheadline).fontWeight(.semibold)

                                Text("Add clubs & track distances").font(.caption).foregroundStyle(.gray)

                            }

                        }

                        Spacer()

                    }

                    VStack(spacing: 12) {

                        Image(systemName: "briefcase").font(.system(size: 42)).foregroundStyle(.gray)

                        Text("No clubs in your bag").font(.caption).foregroundStyle(.gray)

                        Button { showingAddClub = true } label: {

                            Text("Add Club").font(.subheadline).fontWeight(.medium)

                                .padding(.horizontal, 16).padding(.vertical, 8)

                                .background(Color.blue, in: RoundedRectangle(cornerRadius: 10))

                        }

                    }.padding(.vertical, 16)

                }

                .padding(16)

            }

            .sheet(isPresented: $showingAddClub) {

//                AddClubFlowLauncher()

//                    .environmentObject(bagStore)

            }

        }

    }



    var appInfo: some View {

        VStack(spacing: 2) {

            Text("Endless Golf v1.0.0").font(.caption).foregroundStyle(.gray)

            Text("Made with ❤️ for junior golfers").font(.caption2).foregroundStyle(.gray)

        }

        .frame(maxWidth: .infinity)

        .padding(.top, 8)

    }

}
