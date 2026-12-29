//
//  ProfileVM.swift
//  Marko
//
//  Created by Ivan on 26.03.2026.
//

import Foundation

class ProfileVM {
    
    // MARK: - Properties
    
    let auth = AuthService.shared
    
    var userEmail: String {
        
        return auth.currentUser?.email ?? "Guest User"
    }
    
    var userInitials: String {
        
        guard let email = auth.currentUser?.email, let first = email.first else { return "?" }
        
        return String(first).uppercased()
    }
    
    
    // MARK: - Outputs
    
    var didLoadingStateChange: ((Bool) -> Void)?
    
    var didErrorOccur: ((String) -> Void)?
    
    var didFinishAction: (() -> ())?
    
    var didClose: (() -> ())?
    
    // MARK: - Methods
    
    func signOut() {
        
        auth.signOut()
        CoreDataManager.shared.clearMessagesCache()
        CoreDataManager.shared.clearCache()
        
        didFinishAction?()
        
    }
    
    func deleteAccount() {
        auth.deleteAccount { result in
            switch result {
            case .failure(let error):
                self.didErrorOccur?(error.localizedDescription)
                
            case .success():
                
                DispatchQueue.main.async {
                    CoreDataManager.shared.clearMessagesCache()
                    self.didFinishAction?()
                }
                
            }
        }
    }
    
    func refundmMoney() {
        
        let refundEntity = Refund()
        refundEntity.refund()
        
    }
    
    // MARK: - Deinit
    
    deinit {
        print("♻️ ProfileVM deinit")
    }
}
