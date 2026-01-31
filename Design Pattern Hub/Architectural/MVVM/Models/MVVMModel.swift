//
//  MVVMModel.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation

class MVVMModel: MVVMModelCommunicationProtocol {
    
    // MARK: - Properties
    var value: Int?
    
    weak var delegate: MVVMModelDelegate?
    
    // Add code to check cache and fetch data if needed.
    func fetchData() {
        delegate?.didFetchData(value: MVVMConstants.Numeric.zero)
    }
}
