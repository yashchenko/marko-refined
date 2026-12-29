//
//  ProfileCoordinator.swift
//  Marko
//
//  Created by Ivan on 04.05.2026.
//

import UIKit

class ProfileCoordinator: Coordinator {
    
    var navigation: UINavigationController
    
    var childCoordinators = [Coordinator]()
    
    var didFinish: (() -> ())?
    
    
    init(nav: UINavigationController) {
        self.navigation = nav
    }
    
    deinit {
        print("♻️ ProfileCoordinator deinit")
    }
    
    func start() {
        let profileVM = ProfileVM()
        profileVM.didClose = { [weak self] in
            
            self?.didFinish?()
        }
        
        profileVM.didFinishAction = { [weak self] in
            
            self?.navigation.popToRootViewController(animated: true)
            
        }
        
        let profileVC = ProfileVC(vm: profileVM)
        
        navigation.pushViewController(profileVC, animated: true)
    }
}
