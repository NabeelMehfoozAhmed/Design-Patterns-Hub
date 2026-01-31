//
//  MVVMController.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

import Foundation
import UIKit

class MVVMController: UIViewController, MVVMControllerProtocols {
    
    // MARK: - Setup
    func setup(mvvmModel: MVVMModelCommunicationProtocol,
               mvvmView: MVVMViewCommunicationProtocol,
               mvvmViewModel: MVVMViewModelCommunicationProtocol) {
        
        if let mvvmView = mvvmView as? UIView {
            view.addSubview(mvvmView)
        }
        
        mvvmViewModel.view = mvvmView
        mvvmViewModel.model = mvvmModel
    }
}
