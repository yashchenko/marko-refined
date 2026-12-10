//
//  CoreData.swift
//  Marko
//
//  Created by Ivan on 05.05.2026.
//

import Foundation
import CoreData

class CoreDataManager {
    
    static let shared = CoreDataManager()
    
    private init() { }
    
    lazy var persistentContainer: NSPersistentContainer = {
        
        let model = createManagedObjectModel()
        
        let container = NSPersistentContainer(name: "MarkoLocalDB", managedObjectModel: model)
        
        container.persistentStoreDescriptions.forEach { decription in
            
            decription.shouldMigrateStoreAutomatically = true
            decription.shouldInferMappingModelAutomatically = true
            
        }
        
        container.loadPersistentStores { _, error in
            if let error = error as NSError? {
                fatalError("CoreData: Unresolved fatal error \(error.userInfo)")
            }
        }
        
        return container
    }()
    
    var context: NSManagedObjectContext {
        return persistentContainer.viewContext
    }
    
    
    private func createManagedObjectModel() -> NSManagedObjectModel {
        
        let model = NSManagedObjectModel()
        
        let lessonEntity = NSEntityDescription()
        lessonEntity.name = "LessonEntity"
        lessonEntity.managedObjectClassName = "NSManagedObject"
        
        let idAttr = NSAttributeDescription()
        idAttr.name = "id"
        idAttr.attributeType = .stringAttributeType
        idAttr.isOptional = false
        
        let teacherIdAttr = NSAttributeDescription()
        teacherIdAttr.name = "teacherId"
        teacherIdAttr.attributeType = .stringAttributeType
        teacherIdAttr.isOptional = true
        
        let teacherNameAttr = NSAttributeDescription()
        teacherNameAttr.name = "teacherName"
        teacherNameAttr.attributeType = .stringAttributeType
        
        let subjectAttr = NSAttributeDescription()
        subjectAttr.name = "subject"
        subjectAttr.attributeType = .stringAttributeType
        
        let imageURLAttr = NSAttributeDescription()
        imageURLAttr.name = "teacherProfileImageURL"
        imageURLAttr.attributeType = .stringAttributeType
        
        let startTimeAttr = NSAttributeDescription()
        startTimeAttr.name = "startTime"
        startTimeAttr.attributeType = .dateAttributeType
        
        let endTimeAttr = NSAttributeDescription()
        endTimeAttr.name = "endTime"
        endTimeAttr.attributeType = .dateAttributeType
        
        let statusAttr = NSAttributeDescription()
        statusAttr.name = "status"
        statusAttr.attributeType = .stringAttributeType // Status у нас Enum, в БД храним как String (его rawValue)
        
        let meetLinkAttr = NSAttributeDescription()
        meetLinkAttr.name = "zoomMeetingLink"
        meetLinkAttr.attributeType = .stringAttributeType
        meetLinkAttr.isOptional = true
        
        lessonEntity.properties = [
            
            idAttr, teacherIdAttr, teacherNameAttr, subjectAttr, imageURLAttr,
            startTimeAttr, endTimeAttr, statusAttr, meetLinkAttr
            
        ]
        
        let teacherEntity = NSEntityDescription()
        teacherEntity.name = "TeacherEntity"
        teacherEntity.managedObjectClassName = "NSManagedObject"
        
        let tIdAttr = NSAttributeDescription()
        tIdAttr.name = "id"
        tIdAttr.attributeType = .stringAttributeType
        tIdAttr.isOptional = false
        
        let nameAttr = NSAttributeDescription()
        nameAttr.name = "name"
        nameAttr.attributeType = .stringAttributeType
        
        let headlineAttr = NSAttributeDescription()
        headlineAttr.name = "headline"
        headlineAttr.attributeType = .stringAttributeType
        
        let tImageURLAttr = NSAttributeDescription()
        tImageURLAttr.name = "profileImageURL"
        tImageURLAttr.attributeType = .stringAttributeType
        
        let ratingAttr = NSAttributeDescription()
        ratingAttr.name = "rating"
        ratingAttr.attributeType = .doubleAttributeType
        
        let reviewCountAttr = NSAttributeDescription()
        reviewCountAttr.name = "reviewCount"
        reviewCountAttr.attributeType = .integer64AttributeType
        
        let sessionPriceAttr = NSAttributeDescription()
        sessionPriceAttr.name = "sessionPrice"
        sessionPriceAttr.attributeType = .integer64AttributeType
        
        let fullDescriptionAttr = NSAttributeDescription()
        fullDescriptionAttr.name = "fullDescription"
        fullDescriptionAttr.attributeType = .stringAttributeType
        
        let contactURLAttr = NSAttributeDescription()
        contactURLAttr.name = "contactURL"
        contactURLAttr.attributeType = .stringAttributeType
        contactURLAttr.isOptional = true
        
        let tSubjectAttr = NSAttributeDescription()
        tSubjectAttr.name = "subject"
        tSubjectAttr.attributeType = .stringAttributeType
        
        teacherEntity.properties = [
            tIdAttr, nameAttr, headlineAttr, tImageURLAttr,
            ratingAttr, reviewCountAttr, sessionPriceAttr,
            fullDescriptionAttr, contactURLAttr, tSubjectAttr
        ]
        
        let chatMessageEntity = NSEntityDescription()
        chatMessageEntity.name = "ChatMessageEntity"
        chatMessageEntity.managedObjectClassName = "NSManagedObject"
        
        let msgIdAttr = NSAttributeDescription()
        msgIdAttr.name = "id"
        msgIdAttr.attributeType = .stringAttributeType
        msgIdAttr.isOptional = false
        
        let msgChannelIdAttr = NSAttributeDescription()
        msgChannelIdAttr.name = "channelId"
        msgChannelIdAttr.attributeType = .stringAttributeType
        msgChannelIdAttr.isOptional = false
        
        let msgSenderIdAttr = NSAttributeDescription()
        msgSenderIdAttr.name = "senderId"
        msgSenderIdAttr.attributeType = .stringAttributeType
        msgSenderIdAttr.isOptional = false
        
        let msgTextAttr = NSAttributeDescription()
        msgTextAttr.name = "text"
        msgTextAttr.attributeType = .stringAttributeType
        msgTextAttr.isOptional = false
        
        let msgTimestampAttr = NSAttributeDescription()
        msgTimestampAttr.name = "timestamp"
        msgTimestampAttr.attributeType = .dateAttributeType
        msgTimestampAttr.isOptional = false
        
        chatMessageEntity.properties = [
            msgIdAttr, msgChannelIdAttr, msgSenderIdAttr, msgTextAttr, msgTimestampAttr
        ]
        
        model.entities = [lessonEntity, teacherEntity, chatMessageEntity]
        
        
        return model
    }
    
    // MARK: - CRUD
    
    func saveLessons(domainLessons: [Lesson]) {
        
        clearCache()
        
        for lesson in domainLessons {
            let entity = NSEntityDescription.insertNewObject(forEntityName: "LessonEntity", into: context)
            
            entity.setValue(lesson.id, forKey: "id")
            entity.setValue(lesson.teacherId, forKey: "teacherId")
            entity.setValue(lesson.teacherName, forKey: "teacherName")
            entity.setValue(lesson.subject, forKey: "subject")
            entity.setValue(lesson.teacherProfileImageURL, forKey: "teacherProfileImageURL")
            entity.setValue(lesson.startTime, forKey: "startTime")
            entity.setValue(lesson.endTime, forKey: "endTime")
            entity.setValue(lesson.status.rawValue, forKey: "status") // saving as a text
            entity.setValue(lesson.meetingLink, forKey: "zoomMeetingLink")
                    
        }
        
        do {
            
            try context.save()
            print("💾 Core Data: Успешно закэшировано \(domainLessons.count) уроков.")
        } catch {
            
            print("❌ Core Data Save Error: \(error.localizedDescription)")
        }
        
    }
    
    
    func fetchCachedLessons() -> [Lesson] {
            let request = NSFetchRequest<NSManagedObject>(entityName: "LessonEntity")
            request.sortDescriptors = [NSSortDescriptor(key: "startTime", ascending: true)]
            
            do {
                let results = try context.fetch(request)
                var cachedLessons: [Lesson] = []
                
                for item in results {
                    guard
                        let id = item.value(forKey: "id") as? String,
                        let teacherId = item.value(forKey: "teacherId") as? String,
                        let teacherName = item.value(forKey: "teacherName") as? String,
                        let subject = item.value(forKey: "subject") as? String,
                        let imageURL = item.value(forKey: "teacherProfileImageURL") as? String,
                        let startTime = item.value(forKey: "startTime") as? Date,
                        let endTime = item.value(forKey: "endTime") as? Date,
                        let statusStr = item.value(forKey: "status") as? String,
                        let status = LessonStatus(rawValue: statusStr)
                    else { continue }
                    
                    let meetLink = item.value(forKey: "zoomMeetingLink") as? String
                    
                    // Собираем Lesson из локальных данных.
                    // Недостающие поля заполняем "заглушками", т.к. экран списка их не использует.
                    let lesson = Lesson(
                        id: id,
                        userId: "cached",
                        teacherId: teacherId,
                        timeSlotId: "cached",
                        teacherName: teacherName,
                        teacherProfileImageURL: imageURL,
                        subject: subject,
                        studentInitials: "Me",
                        startTime: startTime,
                        endTime: endTime,
                        pricePaidByStudent: 0.0,
                        currency: "UAH",
                        status: status,
                        meetingLink: meetLink
                    )
                    
                    cachedLessons.append(lesson)
                }
                print("📱 Core Data: Загружено \(cachedLessons.count) уроков из кэша.")
                return cachedLessons
                
            } catch {
                print("❌ Core Data Fetch Error: \(error.localizedDescription)")
                return []
            }
        }
        
        private func clearCache() {
            let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "LessonEntity")
            let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
            
            do {
                try context.execute(deleteRequest)
                context.reset()
            } catch {
                print("❌ Core Data Clear Error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Teachers CRUD
    
    func saveTeachers(_ teachers: [Teacher]) {
        clearTeachersCache()
        
        for teacher in teachers {
            let entity = NSEntityDescription.insertNewObject(forEntityName: "TeacherEntity", into: context)
            
            entity.setValue(teacher.id, forKey: "id")
            entity.setValue(teacher.name, forKey: "name")
            entity.setValue(teacher.headline, forKey: "headline")
            entity.setValue(teacher.profileImageURL, forKey: "profileImageURL")
            entity.setValue(teacher.rating, forKey: "rating")
            entity.setValue(teacher.reviewCount, forKey: "reviewCount")
            entity.setValue(teacher.sessionPrice, forKey: "sessionPrice")
            entity.setValue(teacher.fullDescription, forKey: "fullDescription")
            entity.setValue(teacher.contactURL, forKey: "contactURL")
            entity.setValue(teacher.subject, forKey: "subject")
        }
        
        do {
            try context.save()
            print("💾 Core Data: Успешно закэшировано \(teachers.count) учителей.")
        } catch {
            print("❌ Core Data Save Teachers Error: \(error.localizedDescription)")
        }
    }
    
    func fetchCachedTeachers() -> [Teacher] {
        let request = NSFetchRequest<NSManagedObject>(entityName: "TeacherEntity")
        request.sortDescriptors = [NSSortDescriptor(key: "name", ascending: true)]
        
        do {
            let results = try context.fetch(request)
            var cachedTeachers: [Teacher] = []
            
            for item in results {
                guard
                    let id = item.value(forKey: "id") as? String,
                    let name = item.value(forKey: "name") as? String,
                    let headline = item.value(forKey: "headline") as? String,
                    let profileImageURL = item.value(forKey: "profileImageURL") as? String,
                    let rating = item.value(forKey: "rating") as? Double,
                    let reviewCount = item.value(forKey: "reviewCount") as? Int,
                    let sessionPrice = item.value(forKey: "sessionPrice") as? Int,
                    let fullDescription = item.value(forKey: "fullDescription") as? String,
                    let subject = item.value(forKey: "subject") as? String
                else { continue }
                
                let contactURL = item.value(forKey: "contactURL") as? String
                
                let teacher = Teacher(
                    id: id,
                    name: name,
                    headline: headline,
                    profileImageURL: profileImageURL,
                    rating: rating,
                    reviewCount: reviewCount,
                    sessionPrice: sessionPrice,
                    fullDescription: fullDescription,
                    contactURL: contactURL,
                    subject: subject
                )
                
                cachedTeachers.append(teacher)
            }
            print("📱 Core Data: Загружено \(cachedTeachers.count) учителей из кэша.")
            return cachedTeachers
        } catch {
            print("❌ Core Data Fetch Teachers Error: \(error.localizedDescription)")
            return []
        }
    }
    
    func clearTeachersCache() {
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "TeacherEntity")
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        
        do {
            try context.execute(deleteRequest)
            context.reset()
        } catch {
            print("❌ Core Data Clear Teachers Error: \(error.localizedDescription)")
        }
    }
    
    // MARK: - Chat Messages CRUD
    
    func saveMessages(_ messages: [ChatMessage], for channelId: String) {
        clearMessagesCache(for: channelId)
        
        var seenIds = Set<String>()
        
        for message in messages {
            guard !seenIds.contains(message.id) else { continue }
            seenIds.insert(message.id)
            
            let entity = NSEntityDescription.insertNewObject(forEntityName: "ChatMessageEntity", into: context)
            
            entity.setValue(message.id, forKey: "id")
            entity.setValue(message.channelID, forKey: "channelId")
            entity.setValue(message.senderID, forKey: "senderId")
            entity.setValue(message.text, forKey: "text")
            entity.setValue(message.timeStamp, forKey: "timestamp")
        }
        
        do {
            try context.save()
            print("💾 Core Data: Успешно закэшировано \(seenIds.count) сообщений для канала \(channelId).")
        } catch {
            print("❌ Core Data Save Messages Error: \(error.localizedDescription)")
        }
    }
    
    func fetchCachedMessages(for channelId: String) -> [ChatMessage] {
        let request = NSFetchRequest<NSManagedObject>(entityName: "ChatMessageEntity")
        request.predicate = NSPredicate(format: "channelId == %@", channelId)
        request.sortDescriptors = [NSSortDescriptor(key: "timestamp", ascending: true)]
        
        do {
            let results = try context.fetch(request)
            var cachedMessages: [ChatMessage] = []
            
            for item in results {
                guard
                    let id = item.value(forKey: "id") as? String,
                    let channelID = item.value(forKey: "channelId") as? String,
                    let senderID = item.value(forKey: "senderId") as? String,
                    let text = item.value(forKey: "text") as? String,
                    let timeStamp = item.value(forKey: "timestamp") as? Date
                else { continue }
                
                let message = ChatMessage(
                    id: id,
                    channelID: channelID,
                    senderID: senderID,
                    text: text,
                    timeStamp: timeStamp
                )
                
                cachedMessages.append(message)
            }
            print("📱 Core Data: Загружено \(cachedMessages.count) сообщений из кэша для канала \(channelId).")
            return cachedMessages
        } catch {
            print("❌ Core Data Fetch Messages Error: \(error.localizedDescription)")
            return []
        }
    }
    
    private func clearMessagesCache(for channelId: String) {
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "ChatMessageEntity")
        fetchRequest.predicate = NSPredicate(format: "channelId == %@", channelId)
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        
        do {
            try context.execute(deleteRequest)
            context.reset()
        } catch {
            print("❌ Core Data Clear Channel Messages Error: \(error.localizedDescription)")
        }
    }
    
    func clearMessagesCache() {
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "ChatMessageEntity")
        let deleteRequest = NSBatchDeleteRequest(fetchRequest: fetchRequest)
        
        do {
            try context.execute(deleteRequest)
            context.reset()
            print("🗑 Core Data: Кэш сообщений очищен.")
        } catch {
            print("❌ Core Data Clear Messages Error: \(error.localizedDescription)")
        }
    }
}
