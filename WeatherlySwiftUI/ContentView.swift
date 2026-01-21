//
//  ContentView.swift
//  WeatherlySwiftUI
//
//  Created by Alexandra on 21.01.26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        @Environment(\.colorScheme) var colorScheme
        
        ZStack {
            LinearGradient(colors: [.blue, Color("LightBlueColor")],
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()
            VStack {
                Text("Minsk")
                    .font(.system(size: 32, weight: .medium, design: .default))
                    .foregroundStyle(.white)
                    .padding()
                VStack(spacing: 10) {
                    Image(systemName: "cloud.sun.fill")
                        .renderingMode(.original)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: 180, height: 180)
                    Text("23°")
                        .font(.system(size: 70, weight: .medium))
                        .foregroundStyle(.white)
                }
                Spacer()
                HStack(spacing: 20) {
                    DayView(dayOfTheWeek: "SAT", imageName: "cloud.sun.fill", temperature: 24)
                    DayView(dayOfTheWeek: "SUN", imageName: "sparkles", temperature: 25)
                    DayView(dayOfTheWeek: "MON", imageName: "cloud.sun.rain.fill", temperature: 20)
                    DayView(dayOfTheWeek: "TUE", imageName: "sun.haze.fill", temperature: 21)
                    DayView(dayOfTheWeek: "WED", imageName: "cloud.sun.fill", temperature: 23)
                }
                Spacer()
                Button {
                    print("Tapped")
                } label: {
                    Text("Switch to \(colorScheme == .dark ? "Light" : "Dark") Mode")
                        .font(.system(size: 18, weight: .medium, design: .default))
                        .foregroundStyle(.black)
                        .frame(width: 240, height: 60)
                        .background(Color.white)
                        .clipShape(.buttonBorder)
                }
                Spacer()
            }
        }
    }
}

struct DayView: View {
    
    var dayOfTheWeek: String
    var imageName: String
    var temperature: Int
    
    var body: some View {
        VStack(spacing: 5) {
            Text(dayOfTheWeek)
                .font(.system(size: 23, weight: .medium))
                .foregroundStyle(.white)
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 50, height: 50, alignment: .top)
            Text("\(temperature)°")
                .font(.system(size: 23, weight: .medium))
                .foregroundStyle(.white)
        }
    }
}

#Preview {
    ContentView()
}
