//
//  MVCControllerProtocols.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

protocol MVCViewControllerProtocol: MVCModelDelegate, MVCViewDelegate {
    var mvcView: MVCViewCommunicationProtocol? { get set }
    var mvcModel: MVCModelCommunicationProtocol? { get set }
    
    //TODO: Revist and see if these have to be put here, compare it with MVI and MVVM etc, the logic is decided in the controller in case of MVC, hence the reason to declare these here.
    func setup(mvcModel: MVCModelCommunicationProtocol,
               mvcView: MVCViewCommunicationProtocol)
    func fetchData()
    func increment()
}
