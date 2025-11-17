//
//  ViewController.swift
//  ToDoMVP
//
//  Created by Enzo Henrique Botelho Romão on 17/11/25.
//

import UIKit

class HomeViewController: UIViewController, HomeDisplayLogic {
    
    var presenter: HomePresenter!
    
    private let homeView = HomeView()
    private var items: [TodoItem] = []
    
    override func loadView() {
        view = homeView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Home"
        navigationController?.navigationBar.isHidden = true
        homeView.delegate = self
        
        homeView.updateItems(items)
    }
    
    func displayItems(_ items: [TodoItem]) {
        homeView.updateItems(items)
    }
    
    func displayNewItemModal() {
        let modalVC = ModalViewController()
        let modalPresenter = ModalPresenter()
        
        modalVC.presenter = modalPresenter
        modalPresenter.view = modalVC
        modalPresenter.delegate = self
        
        modalVC.modalPresentationStyle = .pageSheet
        let customDetentIdentifier = UISheetPresentationController.Detent.Identifier("customDetent")
        let customDetent = UISheetPresentationController.Detent.custom(identifier: customDetentIdentifier) { context in
            return 280
        }
        modalVC.sheetPresentationController?.detents = [customDetent]
        present(modalVC, animated: true, completion: nil)
    }
    
}

extension HomeViewController: HomeViewDelegate {
    func didTapPlusButton() {
        presenter.didTapAddButton()
    }
    
    func didToggleTask(at index: Int) {
        presenter.toggleItem(at: index)
    }
    
    func didDeleteTask(at index: Int) {
        presenter.deleteItem(at: index)
    }
}

extension HomeViewController: ModalPresenterDelegate {
    func didAddNewTask(title: String) {
        presenter.addNewItem(title: title)
    }
}

