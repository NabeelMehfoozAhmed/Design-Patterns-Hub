//
//  MVVMModelProtocols.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

protocol MVVMModelCommunicationProtocol: AnyObject {
    var value: Int? { get }
    var delegate: MVVMModelDelegate? { get set }
    
    func fetchData()
}

protocol MVVMModelDelegate: AnyObject {
    func didFetchData(value: Int)
}
