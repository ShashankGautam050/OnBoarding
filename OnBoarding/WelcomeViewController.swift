//
//  WelcomeViewController.swift
//  OnBoarding
//
//  Created by Shashank Gautam on 28/12/25.
//

import UIKit

class WelcomeViewController: UIViewController {
    
    @IBOutlet weak var welcomeLabel: UIView!
    let scrollView = UIScrollView()
    private var isConfigured = false

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        if !isConfigured {
                configure()
                isConfigured = true
            }
        
    }
    private func configure(){
      
        scrollView.frame = welcomeLabel.bounds
        scrollView.showsHorizontalScrollIndicator = false
        welcomeLabel.addSubview(scrollView)
        var titles = ["Welcome","Location","All Set"]
        for x in 0..<3{
            let pageView = UIView(frame: CGRect(x: CGFloat(x) * welcomeLabel.frame.size.width, y: 0, width: welcomeLabel.frame.size.width, height: welcomeLabel.frame.size.height))
            
            scrollView.addSubview(pageView)
            
            let label = UILabel(frame: CGRect(x: 10, y: 10, width: pageView.frame.size.width - 20, height: 120))
            
            let image = UIImageView(frame: CGRect(x: 10, y: 10+120+10, width: pageView.frame.size.width - 20, height: pageView.frame.size.height - 60 - 130 - 15))
            
            let button = UIButton(frame: CGRect(x: 10, y: pageView.frame.size.height - 60, width: pageView.frame.width - 20, height: 50))
            
            
            label.textAlignment = .center
            label.font = UIFont(name: "Helvetica-Bold", size: 32)
            pageView.addSubview(label)
            label.text = titles[x]
            
            image.contentMode = .scaleAspectFit
            image.image = UIImage(named: "welcome_\(x)")
            pageView.addSubview(image)
            
            button.tag = x + 1
            button.setTitleColor(.white, for: .normal)
            button.backgroundColor = .black
            button.setTitle("Continue", for: .normal)
            
            if x == 2{
                button.setTitle("Get Started", for: .normal)
            }
            button.addTarget(self, action: #selector(buttonTapped(_ :)), for: .touchUpInside)
            pageView.addSubview(button)
        }
        scrollView.contentSize = CGSize(width: welcomeLabel.frame.size.width * 3, height: welcomeLabel.frame.size.height)
        scrollView.isPagingEnabled = true
    }
    
    @objc func buttonTapped(_ button : UIButton){
        if button.tag == 3{
            Core.shared.notAnewUser()
            dismiss(animated: true)
            return
        }
            
        scrollView.setContentOffset(CGPoint(x: scrollView.bounds.width * CGFloat(button.tag), y: 0), animated: true)
    }
}
