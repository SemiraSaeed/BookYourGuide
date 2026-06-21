//
//  Utilities.swift
//  BookYourGuide
//
//  Created by Samira Omer on 09/05/2023.
//

import Foundation
import UIKit

final class Utilities {
    
    static let shared = Utilities()
    private init() {}
    
    @MainActor
    func topViewController(controller: UIViewController? = nil) -> UIViewController? {
        let controller = controller ?? UIApplication.shared.keyWindow?.rootViewController
            // Add your implementation here
        
        if let navigationController = controller as? UINavigationController{
            return topViewController (controller: navigationController.visibleViewController)
            
        }
        if let tabController = controller as? UITabBarController {
            if let selected = tabController.selectedViewController{
                return topViewController (controller: selected)
            }
            
        }
        if let presented = controller?.presentedViewController {
            return topViewController(controller: presented)
            
        }
        return controller
        }
}

