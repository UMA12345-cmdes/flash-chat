//
//  WelcomeViewController.swift
//  Flash Chat iOS13
//
//  Created by Angela Yu on 21/10/2019.
//  Copyright © 2019 Angela Yu. All rights reserved.
//

import UIKit
import CLTypingLabel

class WelcomeViewController: UIViewController {

    @IBOutlet weak var titleLabel: CLTypingLabel!
    
   
    override func viewDidLoad() {
        super.viewDidLoad()
        print("first call")
        
        var charIndex = 0.0
         titleLabel.text = "⚡️FlashChat"
        for letter in titleLabel.text {
            Timer.scheduledTimer(withTimeInterval: 0.1 * charIndex, repeats: false) { (time) in
                self.titleLabel.text?.append(letter)
            }
            charIndex = charIndex + 1
        }


       
    }
    
    override func viewWillAppear(_ animated: Bool) {
        navigationController?.isNavigationBarHidden = true
        print("second call")
    }
    
    override func viewDidAppear(_ animated: Bool) {
        print("third call")
    }
   
    
    override func viewWillDisappear(_ animated: Bool) {
        navigationController?.isNavigationBarHidden = false
        print("four call")
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        print("five call")
    }
    
    
    @IBAction func registerPressed(_ sender: UIButton) {
        self.performSegue(withIdentifier: "WelcomeToRegister", sender: self)
    }
    

    @IBAction func loginPressed(_ sender: UIButton) {
        self.performSegue(withIdentifier: "WelcomeToLogin", sender: self)
    }
}
