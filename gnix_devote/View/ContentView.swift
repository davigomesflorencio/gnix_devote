//
//  ContentView.swift
//  gnix_devote
//
//  Created by Davi Gomes Florencio on 06/02/26.
//

import SwiftUI
internal import CoreData

struct ContentView: View {
  
  @AppStorage("isDarkMode") private var isDarkMode: Bool = false
  @State var task: String = ""
  @State private var showNewTaskItem: Bool = false
  
  @Environment(\.managedObjectContext) private var viewContext
  
  @FetchRequest(sortDescriptors:  [NSSortDescriptor(keyPath: \Item.timestamp, ascending: true)],
                animation: .default)
  private var items: FetchedResults<Item>
  
  
  private func deleteItems(offsets:IndexSet){
    withAnimation(){
      offsets.map{ items[$0] }.forEach(viewContext.delete)
      
      do{
        try viewContext.save()
      }catch{
        let nsError = error as NSError
        fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
      }
    }
  }
  
  var body: some View {
    NavigationView{
      
      ZStack{
        
        VStack{
          
          HStack(spacing: 10){
            Text("Devote")
              .font(.system(.largeTitle, design: .rounded))
              .fontWeight(.heavy)
              .padding(.leading, 4)
            
            Spacer()
            
            // EDIT BUTTON
            EditButton()
              .font(.system(size: 16, weight: .semibold, design: .rounded))
              .padding(.horizontal, 10)
              .frame(minWidth: 70, minHeight: 24)
              .background(
                Capsule().stroke(Color.white, lineWidth: 2)
              )
            
            // APPEARANCE BUTTON
            Button(action: {
              // TOGGLE APPEARANCE
              isDarkMode.toggle()
              playSound(sound: "sound-tap", type: "mp3")
              //                        feedback.notificationOccurred(.success)
            }, label: {
              Image(systemName: isDarkMode ? "moon.circle.fill" :  "moon.circle")
                .resizable()
                .frame(width: 24, height: 24)
                .font(.system(.title, design: .rounded))
            })
          }
          .padding()
          .foregroundColor(.white)
          
          Spacer(minLength: 80)
          
          Button{
            showNewTaskItem = true
            playSound(sound: "sound-ding", type: "mp3")
            feedback.impactOccurred()
          }label: {
            Image(systemName: "plus.circle")
              .font(.system(size: 30,weight: .semibold,design: .rounded))
            Text("New Task")
              .font(.system(size: 24,weight: .bold,design: .rounded))
          }
          .foregroundColor(.white)
          .padding(.horizontal,20)
          .padding(.vertical,15)
          .background(
            LinearGradient(
              gradient: Gradient(colors:  [Color.pink,Color.blue]), startPoint: UnitPoint.topLeading,
              endPoint: .bottomTrailing
            )
            .clipShape(Capsule())
          )
          .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.25), radius: 8, x: 0.0, y: 4.0)
          
          List{
            ForEach(items){item in
              ListRowItemView(item: item)
            }
            .onDelete(perform: deleteItems)
          }
          .cornerRadius(20) // 1.
          .listStyle(.inset) // 2.
          .padding(20) // 3.
          // .scrollContentBackground(Color.red) // iOS 16
          // .scrollContentBackground(Color.clear) // iOS 16
          // .scrollContentBackground(.hidden) // iOS 16
          .shadow(color: Color(red: 0, green: 0, blue: 0, opacity: 0.3), radius: 12)
          .padding(.vertical, 0)
          .frame(maxWidth: 640)
          
          
          if showNewTaskItem {
            BlankView(
              backgroundColor: isDarkMode ? Color.black : Color.gray,
              backgroundOpacity: isDarkMode ? 0.3 : 0.5)
            .onTapGesture {
              withAnimation() {
                showNewTaskItem = false
              }
            }
            
            NewTaskView(isShowing: $showNewTaskItem)
          }
        }
        
      }
      .onAppear(perform: {
        UITableView.appearance().backgroundColor = .clear
      })
      .navigationBarTitle("Daily tasks",displayMode: .large)
      .navigationBarHidden(true)
      .background(
        BackgroundImageView()
          .blur(radius: 8,opaque: false)
      )
      .background(backgroundGradient.ignoresSafeArea(.all))
    }
    .navigationViewStyle(StackNavigationViewStyle())
  }
}

#Preview {
  ContentView()
    .environment(\.managedObjectContext, PersistenceController.shared.container.viewContext)
}
