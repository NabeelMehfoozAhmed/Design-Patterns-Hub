//
//  MVVMViewModel.swift
//  Design Pattern Hub
//
//  Created by Nash on 31/01/26.
//

class MVVMViewModel: MVVMViewModelCommunicationProtocol {
    
    // MARK: - Properties
    weak var delegate: MVVMViewModelDelegate?
    private var value: Int?
    
    weak var view: MVVMViewCommunicationProtocol? {
        didSet {
            delegate = view as? MVVMViewModelDelegate
            view?.delegate = self
            fetchData()
        }
    }
    
    weak var model: MVVMModelCommunicationProtocol? {
        didSet {
            model?.delegate = self
            fetchData()
        }
    }
    
    func fetchData() {
        guard view != nil, model != nil else {
            return
        }
        model?.fetchData()
    }
    
    func increment() {
        if let value = self.value {
            self.value = value + MVVMConstants.Numeric.one
        }
        delegate?.doDisplayData(text: String(self.value ?? MVVMConstants.Numeric.zero))
    }
}

// MARK: - Extensions
extension MVVMViewModel: MVVMViewDelegate {
    func didTapPlusOneButton() {
        increment()
    }
}

extension MVVMViewModel: MVVMModelDelegate {
    func didFetchData(value: Int) {
        self.value = value
        delegate?.doDisplayData(text: String(value))
    }
}
