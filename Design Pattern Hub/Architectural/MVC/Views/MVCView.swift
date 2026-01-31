//
//  MVCView.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation
import UIKit

class MVCView: UIView, MVCViewCommunicationProtocol {
    
    // MARK: - Properties
    @IBOutlet private weak var valueLabel: UILabel!
    
    weak var delegate: MVCViewDelegate?
    
    deinit {}
    
    func updateUser(text: String) {
        valueLabel.text = text
    }
}

extension MVCView {
    
    // MARK: - Button Actions
    @IBAction func didTapPlusOneButton(_ sender: UIButton) {
        delegate?.didTapPlusOneButton()
    }
}
