//
//  ModalViewController.swift
//  ToDoMVP
//
//  Created by Enzo Henrique Botelho Romão on 17/11/25.
//

import UIKit

class ModalViewController: UIViewController, ModalDisplayLogic {
    
    var presenter: ModalPresenter!
    
    let modalView = ModalView()
    
    private var itemTitle: String = ""
    
    override func loadView() {
        view = modalView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        title = "Modal"
        navigationController?.navigationBar.isHidden = true
        modalView.delegate = self
    }

    func dismissModal() {
        dismiss(animated: true, completion: nil)
    }
}

extension ModalViewController: ModalViewDelegate {
    func titleDidChange(_ sender: UITextField) {
        presenter.updateTitle(sender.text ?? "")
    }
    
    func didTapAddButton() {
        presenter.didTapAddButton()
    }
}

