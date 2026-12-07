//
//  HomeViewModel.swift
//  Marko
//
//  Created by Ivan on 05.09.2025.
//

import Foundation

class HomeViewModel {

    private var db = TeacherRepository()

    private(set) var teachersArray: [Teacher] = []

    var didFetchTeachers: () -> () = { }
    
    var didSelaectTeacher: ((Teacher) -> Void)?
    
    var didSignInTapped: (() -> Void)?
    
    var didMyLessonsTapped: (() -> Void)?

    init(teacherDatabase: TeacherRepository) {
        self.db = teacherDatabase

    }

    
    func signInTappaed() {
        didSignInTapped?()
    }
    
    func myLessonsTapped() {
        didMyLessonsTapped?()
    }
    
    func fetchTeachers() {
        
        let cachedTeachers = CoreDataManager.shared.fetchCachedTeachers()
        
        if !cachedTeachers.isEmpty {
            
            self.teachersArray = cachedTeachers
            self.didFetchTeachers()
        }
        

        db.fetchTeachers { [weak self] result in
            guard let self = self else { return }

            switch result {
            case .failure(let error):
                print(error.localizedDescription)
            case .success(let teachers):
                
                print("success to fetch teachers in home view model")
                DispatchQueue.main.async {
                    self.teachersArray = teachers
                    self.didFetchTeachers()
                    CoreDataManager.shared.saveTeachers(teachers)
                }
            }
        }
    }
}
