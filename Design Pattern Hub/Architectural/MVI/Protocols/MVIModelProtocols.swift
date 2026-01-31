//
//  MVIModelProtocols.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

protocol MVIModelCommunicationProtocol: AnyObject {
    var view: MVIViewCommunicationProtocol? { get set }
    
    func fetchData()
    func increment()
}
