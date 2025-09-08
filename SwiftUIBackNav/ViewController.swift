//
//  ViewController.swift
//  SwiftUIBackNav
//
//  Created by Ishan Malviya on 05/09/25.
//

import UIKit
import SwiftUI

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    private func setupUI() {
        view.backgroundColor = .systemBackground
        
        let swiftUIButton = UIButton(type: .system)
        swiftUIButton.setTitle("Open SwiftUI View", for: .normal)
        swiftUIButton.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        swiftUIButton.backgroundColor = .systemBlue
        swiftUIButton.setTitleColor(.white, for: .normal)
        swiftUIButton.layer.cornerRadius = 12
        swiftUIButton.translatesAutoresizingMaskIntoConstraints = false
        swiftUIButton.addTarget(self, action: #selector(openSwiftUIView), for: .touchUpInside)
        
        view.addSubview(swiftUIButton)
        
        NSLayoutConstraint.activate([
            swiftUIButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            swiftUIButton.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            swiftUIButton.widthAnchor.constraint(equalToConstant: 200),
            swiftUIButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    @objc private func openSwiftUIView() {
        let navigationHelper = NavigationHelper()
        navigationHelper.navigationController = self.navigationController
        
        let swiftUIView = Screen1View()
            .environmentObject(navigationHelper)
        let hostingController = UIHostingController(rootView: swiftUIView)
        navigationController?.pushViewController(hostingController, animated: true)
    }
    
}

