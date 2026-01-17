    //
    //  ContentView.swift
    //  ToDoApp
    //
    //  Created by Kokila on 07/01/26.
    //

import SwiftUI

struct ContentView: View {
    
    @State private var taskText = ""
    @State private var tasks: [String] = []
    
    var body: some View {
        VStack(spacing: 20) {
            Text("My TO-DO List")
                .font(.largeTitle)
                .fontWeight(.bold)
            HStack(spacing: 12) {
                TextField("Enter Task", text: $taskText)
                    .textFieldStyle(.roundedBorder)
                    .frame(maxWidth: 250)
                
                Button("Add Task") {
                    tasks.append(taskText)
                    taskText = ""
                }
                .disabled(taskText.isEmpty)
            }
            
            List{
                ForEach(tasks, id: \.self) {task in
                Text(task)
                }
                .onDelete(perform: deleteTask)
            }
        }
        .padding(.top, 10)
        .padding(.horizontal)
    }
    private func deleteTask(at offsets: IndexSet) {
        tasks.remove(atOffsets: offsets)
    }
}


#Preview {
    ContentView()
}
