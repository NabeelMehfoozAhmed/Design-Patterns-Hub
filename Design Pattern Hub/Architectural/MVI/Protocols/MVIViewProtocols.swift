//
//  MVIViewProtocols.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

protocol MVIViewCommunicationProtocol: AnyObject {
    var intent: MVIIntentCommunicationProtocol? { get set }
    
    func updateUser(text: String)
}
