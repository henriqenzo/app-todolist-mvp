//
//  ModalPresenter.swift
//  ToDoMVP
//
//  Created by Enzo Henrique Botelho Romão on 17/11/25.
//

import Foundation

protocol ModalDisplayLogic: AnyObject {
    func dismissModal()
}

protocol ModalPresenterDelegate: AnyObject {
    func didAddNewTask(title: String)
}

class ModalPresenter {
    
    weak var view: ModalDisplayLogic?
    weak var delegate: ModalPresenterDelegate?
    
    private var currentTitle: String = ""
    
    func updateTitle(_ text: String) {
        self.currentTitle = text
    }
    
    func didTapAddButton() {
        guard !currentTitle.trimmingCharacters(in: .whitespaces).isEmpty else {
            return
        }
        
        delegate?.didAddNewTask(title: currentTitle)
        view?.dismissModal()
    }
}
