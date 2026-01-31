//
//  MVVMView.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation
import UIKit

class MVVMView: UIView, MVVMViewCommunicationProtocol {
    
    // MARK: - Properties
    @IBOutlet private weak var valueLabel: UILabel!
    
    weak var delegate: MVVMViewDelegate?
}

extension MVVMView {
    
    // MARK: - Button Actions
    @IBAction func didTapPlusOneButton(_ sender: UIButton) {
        delegate?.didTapPlusOneButton()
    }
}

// MARK: - MVVMViewModelDelegate
extension MVVMView: MVVMViewModelDelegate {
    
    func doDisplayData(text: String) {
        valueLabel.text = text
    }
}
