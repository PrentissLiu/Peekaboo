//
//  View+Environment.swift
//  Peekaboo
//

import SwiftUI

extension View {
    /// Add an optional value to the environment
    /// The value must conform to ObservableObject and be a class type (AnyObject)
    @ViewBuilder
    func environmentOptional(_ value: (some AnyObject & ObservableObject)?) -> some View {
        if let value {
            self.environmentObject(value)
        } else {
            self
        }
    }
}
