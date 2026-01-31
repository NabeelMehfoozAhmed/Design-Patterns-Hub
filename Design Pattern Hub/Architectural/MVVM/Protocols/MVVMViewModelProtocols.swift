//
//  MVVMViewModelProtocols.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

protocol MVVMViewModelCommunicationProtocol: MVVMModelDelegate, MVVMViewDelegate {
    var delegate: MVVMViewModelDelegate? { get set }
    
    var view: MVVMViewCommunicationProtocol? { get set }
    var model: MVVMModelCommunicationProtocol? { get set }
    
    func fetchData()
    func increment()
}

protocol MVVMViewModelDelegate: AnyObject {
    func doDisplayData(text: String)
}
