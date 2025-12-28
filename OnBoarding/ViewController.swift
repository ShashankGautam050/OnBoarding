//
//  ViewController.swift
//  OnBoarding
//
//  Created by Shashank Gautam on 28/12/25.
//

import UIKit

class ViewController: UIViewController {
    private var didShowOnboarding = false
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        if Core.shared.isNewUser() && !didShowOnboarding{
            didShowOnboarding = true
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "welcome") as! WelcomeViewController
            vc.modalPresentationStyle = .fullScreen
            present(vc, animated: false)
        }
    }
//    override func viewDidLayoutSubviews() {
//        super.viewDidLayoutSubviews()
//        if Core.shared.isNewUser(){
//            let vc = self.storyboard?.instantiateViewController(identifier: "welcome") as! WelcomeViewController
//            vc.modalPresentationStyle = .fullScreen
//            present(vc, animated: true)
//        }
//    }

}

class Core{
    
    static let shared = Core()
    
    func isNewUser() -> Bool{
        print("isNewUser")
        return UserDefaults.standard.bool(forKey: "isNewUser" ) == false
    }
    
    func notAnewUser() {
        UserDefaults.standard.set(true, forKey: "isNewUser")
        print("notAnewUser")
    }
}

