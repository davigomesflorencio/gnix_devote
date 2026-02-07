//
//  NewTaskView.swift
//  gnix_devote
//
//  Created by Davi Gomes Florencio on 06/02/26.
//

import SwiftUI
internal import CoreData
import Combine

struct NewTaskView: View {
  
  @AppStorage("isDarkMode") private var isDarkMode: Bool = false
  @Environment(\.managedObjectContext) private var viewContext
  
  @State private var newTask: String = ""
  @Binding var isShowing: Bool
  
  private var isButtonDisable: Bool {
    newTask.isEmpty
  }
  
  // MARK: - FUNCTION
  
  private func addItem() {
    withAnimation {
      let newItem = Item(context: viewContext)
      newItem.timestamp = Date()
      newItem.task = newTask
      newItem.completion = false
      newItem.id = UUID()
      
      do {
        try viewContext.save()
      } catch {
        let nsError = error as NSError
        fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
      }
      
      newTask = ""
      hideKeyboard()
      isShowing = false
    }
  }
  
  var body: some View {
    VStack{
      Spacer()
      
      VStack(spacing:16){
        
        TextField("New Task",text: $newTask)
          .foregroundColor(.pink)
          .font(.system(size: 24,weight: .bold,design: .rounded))
          .padding()
          .background(
            isDarkMode ? Color(UIColor.tertiarySystemBackground) : Color(UIColor.secondarySystemBackground)
          )
          .cornerRadius(10)
        
        Button{
          addItem()
          playSound(sound: "sound-ding", type: "mp3")
        }label: {
          Spacer()
          Text("Save")
            .font(.system(size: 24,weight: .bold,design: .rounded))
          Spacer()
        }
        .disabled(isButtonDisable)
        .onTapGesture {
          if isButtonDisable {
            playSound(sound: "sound-tap", type: "mp3")
          }
        }
        .padding()
        .foregroundColor(.white)
        .background(isButtonDisable ? Color.blue : Color.pink)
        .cornerRadius(10)
        
      }
      .padding(.horizontal)
      .padding(.vertical,20)
      .background(
        isDarkMode ? Color(UIColor.secondarySystemBackground) : Color.white
      )
      .cornerRadius(16)
      .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.65), radius: 24)
      .frame(maxWidth: 640)
    }
    .padding()
  }
}

#Preview {
  NewTaskView(isShowing: .constant(true))
    .background(Color.gray.edgesIgnoringSafeArea(.all))
  
}
