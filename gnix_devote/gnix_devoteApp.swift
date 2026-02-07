//
//  gnix_devoteApp.swift
//  gnix_devote
//
//  Created by Davi Gomes Florencio on 06/02/26.
//

import SwiftUI
internal import CoreData

@main
struct gnix_devoteApp: App {
  
  let persitenceController = PersistenceController.shared
  
  @AppStorage("isDarkMode") var isDarkMode : Bool = false
  
  var body: some Scene {
    WindowGroup {
      ContentView()
        .environment(\.managedObjectContext, persitenceController.container.viewContext)
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }
  }
}
