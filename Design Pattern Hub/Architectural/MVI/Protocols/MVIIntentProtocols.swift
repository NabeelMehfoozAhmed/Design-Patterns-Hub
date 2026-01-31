//
//  MVIIntentProtocols.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

protocol MVIIntentCommunicationProtocol: AnyObject {
    var model: MVIModelCommunicationProtocol? { get set }
    
    func invokeIntent(state: MVIIntentState)
}
