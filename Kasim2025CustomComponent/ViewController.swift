//
//  ViewController.swift
//  Kasim2025CustomComponent
//
//  Created by Sefa Aycicek on 26.11.2025.
//

import UIKit
import SnapKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        //addTextField1()
        
        addTextFieldSnapKit()
    }
    
    func addTextField1() {
        let textField = UITextField()
        textField.placeholder = "Hello World"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(textField)
        
        var constraints: [NSLayoutConstraint] = []
        
        constraints.append(textField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20))
        constraints.append(textField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20))
        constraints.append(textField.topAnchor.constraint(equalTo: view.topAnchor, constant: 100))
        
        
        let button = UIButton(type: .system)
        button.setTitle("Tap Me", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(button)
        
        constraints.append(button.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 20))
        constraints.append(button.leadingAnchor.constraint(equalTo: textField.leadingAnchor, constant: 20))
        constraints.append(button.trailingAnchor.constraint(equalTo: textField.trailingAnchor, constant: -20))
        
        
        NSLayoutConstraint.activate(constraints)
    }
    
    func addTextFieldSnapKit() {
        let textField = UITextField()
        textField.placeholder = "Hello World"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(textField)
        
        textField.snp.makeConstraints { (make) in
            make.leading.trailing.equalToSuperview().inset(20)
            make.top.equalToSuperview().inset(100)
        }
        
        let button = UIButton(type: .system)
        button.setTitle("Tap Me", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(button)
        
        
        button.snp.makeConstraints { make in
            make.leading.trailing.equalTo(textField)
            make.top.equalTo(textField.snp.bottom).offset(30)
        }
        
    }
}

