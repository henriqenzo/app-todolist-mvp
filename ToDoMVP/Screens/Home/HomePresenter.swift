//
//  HomePresenter.swift
//  ToDoMVP
//
//  Created by Enzo Henrique Botelho Romão on 17/11/25.
//

import Foundation

protocol HomeDisplayLogic: AnyObject {
    func displayItems(_ items: [TodoItem])
    func displayNewItemModal() 
}

class HomePresenter {
    
    weak var view: HomeDisplayLogic?
    
    private var items: [TodoItem] = []
    
//    init() {}
    
    func didTapAddButton() {
        view?.displayNewItemModal()
    }
    
    func addNewItem(title: String) {
        let newItem = TodoItem(title: title)
        items.append(newItem)
        view?.displayItems(items)
    }
    
    func deleteItem(at index: Int) {
        guard items.indices.contains(index) else { return }
        items.remove(at: index)
        view?.displayItems(items)
    }
    
    func toggleItem(at index: Int) {
        guard items.indices.contains(index) else { return }
        items[index].toggleCompletion()
        view?.displayItems(items)
    }
}
