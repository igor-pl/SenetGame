//
//  Item.swift
//  CompScienceIA
//
//  Created by Igor Rybkowski on 24/04/2026.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
