//
//  MVCModelProtocols.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

protocol MVCModelCommunicationProtocol: AnyObject {
    var delegate: MVCModelDelegate? { get set }
    
    func fetchData()
}

protocol MVCModelDelegate: AnyObject {
    func didFetchData(value: Int)
}
