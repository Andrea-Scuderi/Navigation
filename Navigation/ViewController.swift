//
//  ViewController.swift
//  Navigation
//
//  Created by Andrea Scuderi on 8/3/25.
//

import UIKit

class ViewController: UIViewController {
    
    lazy var button: UIButton = {
        let view = UIButton(type: .system)
        view.addTarget(self, action: #selector(onClick), for: .touchUpInside)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    init() {
        super.init(nibName: nil, bundle: nil)
        setupView()
        setupConstraints()
        setupBinding()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    func setupView() {
        view.backgroundColor = .white
        view.addSubview(button)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            button.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            button.heightAnchor.constraint(equalToConstant: 55),
            button.widthAnchor.constraint(equalToConstant: 100)
        ])
    }
    
    func setupBinding() {
        let attributes = AttributeContainer([
            .foregroundColor: UIColor.black
        ])
        let title = AttributedString("Main", attributes: attributes)
        if #available(iOS 26.0, *) {
            navigationItem.attributedTitle = title
        } else {
            navigationItem.title = "Main"
        }
        button.setTitle("Go to Details", for: .normal)
    }
    
    @objc
    func onClick() {
        let appearance = UINavigationBarAppearance()
        appearance.titleTextAttributes = [.foregroundColor: UIColor.white]
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.white]
        if #available(iOS 26.0, *) {
            appearance.subtitleTextAttributes = [.foregroundColor: UIColor.white]
            appearance.largeSubtitleTextAttributes = [.foregroundColor: UIColor.white]
        } else {
            navigationController?.navigationBar.tintColor = .white
            navigationItem.backButtonDisplayMode = .minimal
        }
        appearance.backgroundColor = .black.withAlphaComponent(0.3)
        navigationController?.navigationBar.standardAppearance = appearance
        
        let detailsViewController = DetailsViewController()
        navigationController?.pushViewController(detailsViewController, animated: true)
    }
}
