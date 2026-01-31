//
//  MVVMViewProtocols.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

protocol MVVMViewCommunicationProtocol: AnyObject {
    var delegate: MVVMViewDelegate? { get set }
}

protocol MVVMViewDelegate: AnyObject {
    func didTapPlusOneButton()
}
