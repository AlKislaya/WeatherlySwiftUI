//
//  ContentView.swift
//  WeatherlySwiftUI
//
//  Created by Alexandra on 21.01.26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack {
            BackgroundView(topColor: .blue, bottomColor: Color("LightBlueColor"))
            VStack {
                CityTextView(cityName: "Minsk")
                ActualWeatherView(imageName: "cloud.sun.fill", temperature: 24)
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
                    ColorScemeSwitcher()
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

struct BackgroundView: View {
    var topColor: Color
    var bottomColor: Color
    
    var body: some View {
        LinearGradient(colors: [topColor, bottomColor],
                       startPoint: .topLeading,
                       endPoint: .bottomTrailing)
            .ignoresSafeArea()
    }
}

struct CityTextView: View {
    var cityName: String
    
    var body: some View {
        Text(cityName)
            .font(.system(size: 32, weight: .medium, design: .default))
            .foregroundStyle(.white)
            .padding()
    }
}

struct ActualWeatherView: View {
    var imageName: String
    var temperature: Int
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: imageName)
                .renderingMode(.original)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 180, height: 180)
            Text("\(temperature)°")
                .font(.system(size: 70, weight: .medium))
                .foregroundStyle(.white)
        }
    }
}



#Preview {
    ContentView()
}
