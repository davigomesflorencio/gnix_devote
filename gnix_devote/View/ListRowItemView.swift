//
//  ListRowItemView.swift
//  gnix_devote
//
//  Created by Davi Gomes Florencio on 06/02/26.
//

import SwiftUI
internal import CoreData
import Combine

struct ListRowItemView: View {
  @Environment(\.managedObjectContext) var viewContext
  @ObservedObject var item: Item
  
  var body: some View {
    Toggle(isOn: $item.completion){
      Text(item.task ?? " ")
        .font(.system(.title2,design: .rounded))
        .fontWeight(.heavy)
        .foregroundColor(item.completion ? Color.pink : Color.primary)
        .padding(.vertical,8)
        .animation(.default, value: item.completion)
    }
    .toggleStyle(CheckboxStyle())
    .onReceive(item.objectWillChange, perform:  {_ in
      if self.viewContext.hasChanges{
        try? self.viewContext.save()
      }
    })
  }
}

