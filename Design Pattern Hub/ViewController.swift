//
//  ViewController.swift
//  Design Pattern Hub
//
//  Created by Nabeel Mehfooz Ahmed on 31/01/26.
//

import UIKit

import Foundation
import UIKit

class ViewController: UIViewController, UINavigationControllerDelegate {
    
    var dependencyInjector = DependencyInjector.shared
    
    @IBAction func didTapMVCButton(_ sender: UIButton) {
        if let mvcController = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVCController.self), for: "mvccontroller") as? MVCController,
           let mvcModel = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVCModel.self), for: "mvcmodel") as? MVCModel,
           let mvcView = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVCView.self), for: "mvcview") as? MVCView {
            mvcController.setup(mvcModel: mvcModel,
                                mvcView: mvcView)
            self.navigationController?.pushViewController(mvcController, animated: true)
        }
    }
    
    @IBAction func didTapMVIButton(_ sender: UIButton) {
        if let mviController = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVIController.self), for: "mvicontroller") as? MVIController,
           let mviIntent = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVIIntent.self), for: "mviintent") as? MVIIntent,
           let mviModel = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVIModel.self), for: "mvimodel") as? MVIModel,
           let mviView = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVIView.self), for: "mviview") as? MVIView {
            mviController.setup(mviIntent: mviIntent,
                                mviModel: mviModel,
                                mviView: mviView)
            self.navigationController?.pushViewController(mviController, animated: true)
        }
    }
    
    @IBAction func didTapMVVMButton(_ sender: UIButton) {
        if let mvvmController = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVVMController.self), for: "mvvmcontroller") as? MVVMController,
           let mvvmModel = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVVMModel.self), for: "mvvmmodel") as? MVVMModel,
           let mvvmView = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVVMView.self), for: "mvvmview") as? MVVMView,
           let mvvmViewModel = dependencyInjector.getAllocationObject(of: NSStringFromClass(MVVMViewModel.self), for: "mvvmviewmodel") as? MVVMViewModel {
            mvvmController.setup(mvvmModel: mvvmModel,
                                 mvvmView: mvvmView,
                                 mvvmViewModel: mvvmViewModel)
            self.navigationController?.pushViewController(mvvmController, animated: true)
        }
    }
}

