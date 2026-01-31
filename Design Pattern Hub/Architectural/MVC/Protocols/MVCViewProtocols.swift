//
//  MVCViewProtocols.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

protocol MVCViewCommunicationProtocol: AnyObject {
    var delegate: MVCViewDelegate? { get set }
    
    func updateUser(text: String)
}

protocol MVCViewDelegate: AnyObject {
    func didTapPlusOneButton()
}
