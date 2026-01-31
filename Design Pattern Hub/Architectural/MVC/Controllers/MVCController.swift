//
//  MVCController.swift
//  Design Pattern Hub
//
//  Created by Nabeel Mehfooz Ahmed on 31/01/26.
//

import UIKit

class MVCController: UIViewController, MVCViewControllerProtocol {
    
    // MARK: - Properties
    var mvcView: MVCViewCommunicationProtocol?
    var mvcModel: MVCModelCommunicationProtocol?
    private var value: Int?
    
    deinit {}
    
    // MARK: - Setup
    func setup(mvcModel: MVCModelCommunicationProtocol,
               mvcView: MVCViewCommunicationProtocol) {
        if let mvcView = mvcView as? MVCView {
            view.addSubview(mvcView)
            mvcView.delegate = self
            self.mvcView = mvcView
        }
        mvcModel.delegate = self
        self.mvcModel = mvcModel
        fetchData()
    }
    
    // MARK: - Initialization
    func fetchData() {
        mvcModel?.fetchData()
    }
    
    func increment() {
        if let value = self.value {
            self.value = value + MVCConstants.Numeric.one
            mvcView?.updateUser(text: String(value))
        }
    }
}

// MARK: - MVCModelDelegate
extension MVCController: MVCModelDelegate {
    func didFetchData(value: Int) {
        self.value = value
        mvcView?.updateUser(text: String(value))
    }
}

// MARK: - MVCViewDelegate
extension MVCController: MVCViewDelegate {
    func didTapPlusOneButton() {
        increment()
    }
}
