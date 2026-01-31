//
//  DependencyInjector.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation
import UIKit

final class DependencyInjector {
    
    static let shared = DependencyInjector()
    var objectDict = [String: Any]()
    
    // TODO: explore if type could be passed
    private func allocateObject(of type: String) -> Any? {
        guard let xib = xib(named: type) else {
            return NSClassFromString(type)?.alloc()
        }
        return xib
    }
    
    private func xib(named xibName: String) -> Any? {
        let nibName = xibName.components(separatedBy: ".").last ?? xibName
        guard Bundle.main.path(forResource: nibName, ofType: "nib") != nil else {
            return nil
        }
        return Bundle.main.loadNibNamed(nibName, owner: nil, options: nil)?.first
    }
    
    // TODO: check commented code
    func getAllocationObject(of type: String, for id: String) -> Any? {
        // var object = objectDict[id]
        // if object == nil {
        //     object = allocateObject(of: type)
        //     if object != nil {
        //         objectDict[id] = object
        //     }
        // }
        
        return allocateObject(of: type)
    }
    
    //TODO: write logic to clear the allocations and use the below method to clear
    func deallocateObject(for id: String) {
        objectDict[id] = nil
    }
}
