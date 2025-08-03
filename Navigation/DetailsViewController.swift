//
//  DetailsViewController.swift
//  Navigation
//
//  Created by Andrea Scuderi on 8/3/25.
//

import UIKit

class DetailsViewController: UIViewController {
    
    lazy var contentView: UIScrollView = {
        let view = UIScrollView()
        view.contentInsetAdjustmentBehavior = .never
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    lazy var heroImage: UIImageView = {
        let view = UIImageView(image: nil)
        view.translatesAutoresizingMaskIntoConstraints = false
        view.contentMode = .scaleAspectFill
        return view
    }()
    
    lazy var content: UILabel = {
        let view = UILabel()
        view.numberOfLines = 0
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

    override func viewWillDisappear(_ animated: Bool) {
        let appearance = UINavigationBarAppearance()
        appearance.largeTitleTextAttributes = [.foregroundColor: UIColor.black]
        appearance.titleTextAttributes = [.foregroundColor: UIColor.black]
        if #available(iOS 26.0, *) {
            appearance.subtitleTextAttributes = [.foregroundColor: UIColor.black]
            appearance.largeSubtitleTextAttributes = [.foregroundColor: UIColor.black]
        }
        navigationController?.navigationBar.standardAppearance = appearance
    }
    
    func setupView() {
        view.backgroundColor = .white
        view.addSubview(contentView)
        contentView.addSubview(heroImage)
        contentView.addSubview(content)
    }
    
    func setupConstraints() {
        NSLayoutConstraint.activate([
            heroImage.topAnchor.constraint(equalTo: contentView.topAnchor),
            heroImage.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            heroImage.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            heroImage.widthAnchor.constraint(equalTo: view.widthAnchor),
            heroImage.heightAnchor.constraint(equalToConstant: 200),
            
            content.topAnchor.constraint(equalTo: heroImage.bottomAnchor, constant: 50),
            content.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            content.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            content.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            contentView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            contentView.topAnchor.constraint(equalTo: view.topAnchor),
            contentView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        ])
    }
    
    func setupBinding() {
        
        navigationItem.title = "Title"
        if #available(iOS 26.0, *) {
            navigationItem.subtitle = "Subtitle"
            navigationItem.largeTitle = "Large Title"
            navigationItem.largeSubtitle = "Large Subtitle"
        }  else {
        
        }
        navigationItem.largeTitleDisplayMode = .automatic
        heroImage.image = UIImage(named: "hero-image")
        
        content.text = loremIpsum
        content.font = UIFont.systemFont(ofSize: 24)
    }
}
