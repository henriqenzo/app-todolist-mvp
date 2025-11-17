//
//  TodoItem.swift
//  ToDoMVP
//
//  Created by Enzo Henrique Botelho Romão on 17/11/25.
//

import Foundation

struct TodoItem: Identifiable {
    let id: UUID = UUID()
    var title: String
    var isCompleted: Bool = false
    
    mutating func toggleCompletion() {
        isCompleted.toggle()
    }
}
