//
//  MVIModel.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation

class MVIModel: MVIModelCommunicationProtocol {
    
    // MARK: - Properties
    private var value: Int?
    private var transientValue: Int?
    
    weak var view: MVIViewCommunicationProtocol? {
        didSet {
            view?.updateUser(text: MVIConstants.String.zero)
        }
    }
    
    func fetchData() {
        transientValue = value
        view?.updateUser(text: MVIConstants.String.zero)
    }
    
    func increment() {
        if let value = transientValue {
            transientValue = value + MVIConstants.Numeric.one
        }
        view?.updateUser(text: String(transientValue ?? MVIConstants.Numeric.zero))
    }
}
