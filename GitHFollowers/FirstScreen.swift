//
//  ViewController.swift
//  GitHFollowers
//
//  Created by ADIL RAMZAN on 20/08/2025.
//

import UIKit

class FirstScreen: UIViewController {
    
    let nextBtn = UIButton()

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpBtn()
        view.backgroundColor = .systemBackground
        title = "First Screen"
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationController?.navigationBar.tintColor = .systemRed


    }
    
    func setUpBtn(){
        view.addSubview(nextBtn)
        
        nextBtn.configuration = .filled()
        nextBtn.configuration?.baseBackgroundColor = .systemPink
        nextBtn.configuration?.title = "Next"
        
        nextBtn.addTarget(self, action: #selector(gotoNextScreen), for: .touchUpInside)
        
        nextBtn.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            nextBtn.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            nextBtn.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            nextBtn.widthAnchor.constraint(equalToConstant: 200),
            nextBtn.heightAnchor.constraint(equalToConstant: 50)
        ])
    }

    @objc func gotoNextScreen(){
        let nextScreen = SecondScreen()
        nextScreen.title = "Second Screen"
        navigationController?.pushViewController(nextScreen, animated: true)
    }
}

