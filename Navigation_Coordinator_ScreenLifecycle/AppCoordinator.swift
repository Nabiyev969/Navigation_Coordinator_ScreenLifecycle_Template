//
//  AppCoordinator.swift
//  Navigation_Coordinator_ScreenLifecycle
//
//  Created by Nabiyev Anar on 13.01.26.
//

import UIKit

protocol Coordinator {
    var navigationController: UINavigationController { get set }
    func start()
}

final class AppCoordinator: Coordinator {
    
    var navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let vc = MainViewController()
        vc.coordinator = self
        navigationController.pushViewController(vc, animated: false)
    }
    
    func showDetail() {
        let detailVC = DetailViewController()
        navigationController.pushViewController(detailVC, animated: true)
    }
}
