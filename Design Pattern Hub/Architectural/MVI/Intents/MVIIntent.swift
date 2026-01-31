//
//  MVIIntent.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation

enum MVIIntentState {
    case fetchData
    case increment
}

class MVIIntent: MVIIntentCommunicationProtocol {
    
    // MARK: - Properties
    var model: MVIModelCommunicationProtocol?
    
    deinit {}
    
    func invokeIntent(state: MVIIntentState) {
        switch state {
        case .fetchData:
            model?.fetchData()
        case .increment:
            model?.increment()
        }
    }
}
