//
//  UIFont+Poppins.swift
//  Task Explorer
//
//  Created by Naufal Hilmi on 24/02/26.
//

import UIKit

public enum PoppinsWeight: String {
    case regular = "Poppins-Regular"
    case medium = "Poppins-Medium"
    case semiBold = "Poppins-SemiBold"
    case bold = "Poppins-Bold"
    case light = "Poppins-Light"
    case extraBold = "Poppins-ExtraBold"
}

extension UIFont {

    static func poppins(_ weight: PoppinsWeight, size: CGFloat) -> UIFont {
        guard let font = UIFont(name: weight.rawValue, size: size) else {
            assertionFailure("❌ Font \(weight.rawValue) not found.")
            return UIFont.systemFont(ofSize: size)
        }
        return font
    }
}
