//
//  NavigationHelper.swift
//  SwiftUIBackNav
//
//  Created by Ishan Malviya on 05/09/25.
//

import SwiftUI
import UIKit

class NavigationHelper: ObservableObject {
    static let shared = NavigationHelper()
    
    weak var navigationController: UINavigationController?
    
    private init() {}
    
    func popToScreen(_ targetScreen: Int) {
        guard let navController = navigationController else { return }
        
        // Calculate the target index in the navigation stack
        // ViewController (0) -> Screen1 (1) -> Screen2 (2) -> Screen3 (3) -> Screen4 (4) -> Screen5 (5)
        let targetIndex = targetScreen // Screen number corresponds to index
        
        if targetIndex < navController.viewControllers.count {
            let targetViewController = navController.viewControllers[targetIndex]
            print("Target View Controller: \(targetViewController)")
            
            navController.popToViewController(targetViewController, animated: true)
        }
    }
    
    func popToRoot() {
        navigationController?.popToRootViewController(animated: true)
    }
}
