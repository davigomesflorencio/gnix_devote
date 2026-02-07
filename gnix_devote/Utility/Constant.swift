//
//  Constant.swift
//  gnix_devote
//
//  Created by Davi Gomes Florencio on 06/02/26.
//

import SwiftUI


let formatter :DateFormatter = {
  let formatter = DateFormatter()
  formatter.dateStyle = .short
  formatter.timeStyle = .medium
  return formatter
}()

var backgroundGradient: LinearGradient {
  return LinearGradient(gradient: Gradient(colors : [Color.blue, Color.pink]), startPoint: .topLeading, endPoint: .bottomTrailing)
}

let feedback = UIImpactFeedbackGenerator(style: .medium)
