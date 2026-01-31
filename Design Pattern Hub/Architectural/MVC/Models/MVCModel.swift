//
//  MVCModel.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation

class MVCModel: MVCModelCommunicationProtocol {
    
    // MARK: - Properties
    weak var delegate: MVCModelDelegate?
    
    deinit {}
    
    func fetchData() {
        delegate?.didFetchData(value: MVCConstants.Numeric.zero)
    }
}
