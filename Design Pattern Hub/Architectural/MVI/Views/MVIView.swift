//
//  MVIView.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation
import UIKit

class MVIView: UIView, MVIViewCommunicationProtocol {
    
    // MARK: - Properties
    @IBOutlet private weak var valueLabel: UILabel!
    
    weak var intent: MVIIntentCommunicationProtocol? {
        didSet {
            intent?.invokeIntent(state: .fetchData)
        }
    }
    
    // TODO: make UI change based on the state and also revisit if the MVI is rightly implemented
    func updateUser(text: String) {
        valueLabel.text = text
    }
}

extension MVIView {
    
    // MARK: - Button Actions
    @IBAction func didTapPlusOneButton(_ sender: UIButton) {
        intent?.invokeIntent(state: .increment)
    }
}
