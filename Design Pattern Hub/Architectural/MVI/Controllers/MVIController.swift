//
//  MVIController.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation
import UIKit

class MVIController: UIViewController, MVIControllerProtocols {
    
    // MARK: - Setup
    func setup(mviIntent: MVIIntentCommunicationProtocol,
               mviModel: MVIModelCommunicationProtocol,
               mviView: MVIViewCommunicationProtocol) {
        if let mviView = mviView as? MVIView {
            view.addSubview(mviView)
            mviView.intent = mviIntent
        }
        mviIntent.model = mviModel
        mviModel.view = mviView
    }
}
