//
//  MainViewController.swift
//  Navigation_Coordinator_ScreenLifecycle
//
//  Created by Nabiyev Anar on 13.01.26.
//

import UIKit
import SnapKit

final class MainViewController: UIViewController {

    private lazy var openDetailButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Open Detail", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .systemIndigo
        button.layer.cornerRadius = 16
        button.addTarget(self, action: #selector(didTapOpen), for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Main"
        view.backgroundColor = .systemBackground
        
        setupUI()
    }
    
    private func setupUI() {
        view.addSubview(openDetailButton)
        
        openDetailButton.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.centerY.equalToSuperview()
            make.height.equalTo(40)
            make.width.equalTo(100)
        }
    }

    @objc
    private func didTapOpen() {
        navigationController?.pushViewController(DetailViewController(), animated: true)
    }

}

