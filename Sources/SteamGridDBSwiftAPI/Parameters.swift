//
//  Parameters.swift
//  SteamGridDBSwiftAPI
//
//  Created by 256 Arts on 2025-11-10.
//
        
import Foundation

public enum MimeType: String, Sendable {
    case png = "image/png"
    case jpeg = "image/jpeg"
}

public enum Platform: String, Sendable {
    case steam, origin, egs, bnet, uplay, flashpoint, eshop
}

public enum GridStyle: String, Sendable {
    case alternate, blurred, white_logo, material, no_logo
}

public enum GridDimensions: String, Sendable {
    case x460x215 = "460x215"
    case x920x430 = "920x430"
    case x600x900 = "600x900"
    case x342x482 = "342x482"
    case x660x930 = "660x930"
    case x512x512 = "512x512"
    case x1024x1024 = "1024x1024"
}

public enum HeroStyle: String, Sendable {
    case alternate, blurred, material
}

public enum HeroDimensions: String, Sendable {
    case x1920x620 = "1920x620"
    case x3840x1240 = "3840x1240"
    case x1600x650 = "1600x650"
}

public enum LogoStyle: String, Sendable {
    case official, white, black, custom
}

public enum IconStyle: String, Sendable {
    case official, custom
}

public enum IconDimension: String, Sendable {
    case x8 = "8", x10 = "10", x14 = "14", x16 = "16", x20 = "20", x24 = "24", x28 = "28", x32 = "32", x35 = "35", x40 = "40", x48 = "48", x54 = "54", x56 = "56", x57 = "57", x60 = "60", x64 = "64", x72 = "72", x76 = "76", x80 = "80", x90 = "90", x96 = "96", x100 = "100", x114 = "114", x120 = "120", x128 = "128", x144 = "144", x150 = "150", x152 = "152", x160 = "160", x180 = "180", x192 = "192", x194 = "194", x256 = "256", x310 = "310", x512 = "512", x768 = "768", x1024 = "1024"
}
