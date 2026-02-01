//
//  ChatViewController.swift
//  Flash Chat iOS13
//
//  Created by Angela Yu on 21/10/2019.
//  Copyright © 2019 Angela Yu. All rights reserved.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class ChatViewController: UIViewController {

    @IBOutlet weak var tableView: UITableView!
    @IBOutlet weak var messageTextfield: UITextField!
    
    let db = Firestore.firestore()
    
    var message: [Message] = [
        Message(message: "hr@y", body: "hello"),
        Message(message: "h1r@y", body: "hi"), Message(message: "hr3@y", body: "who"),
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
//        tableView.delegate=self
        tableView.dataSource=self
       // tableView.register(UITableViewCell.self, forCellReuseIdentifier: K.cellIdentifier)
        title = "FlashChat"
        navigationItem.hidesBackButton = true
       tableView.register(UINib(nibName: K.cellNibName, bundle: nil), forCellReuseIdentifier: K.cellIdentifier)
        loadMesage()
    }
    
    func loadMesage(){
       
        db.collection(K.FStore.collectionName).order(by: K.FStore.dateField).addSnapshotListener { (querynapshot, error) in
            if let e=error{
                print(e)
            }else{
                self.message = []
                if let snapshot = querynapshot?.documents {
                    for doc in snapshot {
                        let data = doc.data()
                        if let sender = data[K.FStore.senderField] as? String, let msgbody = data[K.FStore.bodyField] as? String {
                            let newMsg = Message(message: sender, body: msgbody)
                            self.message.append(newMsg)
                            DispatchQueue.main.async {
                                self.tableView.reloadData()
                                let indexPath = IndexPath(row: self.message.count-1, section: 0)
                                self.tableView.scrollToRow(at: indexPath, at: .top, animated: true)
                            }
                        }
                        
                    }
                }
            }
        }
    }
    
    @IBAction func sendPressed(_ sender: UIButton) {
        if let messageBody = messageTextfield.text, let messageSender = Auth.auth().currentUser?.email {
            do {
             db.collection(K.FStore.collectionName).addDocument(data: [
                    K.FStore.senderField: messageSender,
                    K.FStore.bodyField: messageBody,
                    K.FStore.dateField: Date().timeIntervalSince1970
                ]) { (error) in
                    if let e = error {
                        print(e)
                        
                    }else{
                        print("Document added with ID: ")
                        DispatchQueue.main.async {
                            self.loadMesage()
                            self.messageTextfield.text = ""
                        }
                    }
                    
                }
             
            } catch {
              print("Error adding document: \(error)")
            }
            
        }
    }
    
    @IBAction func logoutPressed(_ sender: UIButton) {
        print("button pressed")
        do {
          try Auth.auth().signOut()
           
            //dismiss(animated: true)
            if let navigationController = navigationController {
                        navigationController.popToRootViewController(animated: false)
                    }
                    
                    view.window?.rootViewController?.dismiss(animated: true)

           
        } catch let signOutError as NSError {
            
          print("Error signing out: %@", signOutError)
        }
    }
    
    

}

extension ChatViewController: UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return message.count
    }
    
    func tableView(_ tableView: UITableView,
                   cellForRowAt indexPath: IndexPath) -> UITableViewCell {
    let messagess = message[indexPath.row]

        let cell = tableView.dequeueReusableCell(
            withIdentifier: K.cellIdentifier,
            for: indexPath
        ) as! MessageCell

        cell.label.text = messagess.body
        
        if messagess.message == Auth.auth().currentUser?.email {
            cell.leftImageView.isHidden = true
            cell.rightImageView.isHidden = false
            cell.messageBubble.backgroundColor = UIColor(named: K.BrandColors.lightPurple)
            cell.label.textColor = UIColor(named: K.BrandColors.purple)
        }else{
            cell.leftImageView.isHidden = false
            cell.rightImageView.isHidden = true
            cell.messageBubble.backgroundColor = UIColor(named: K.BrandColors.purple)
            cell.label.textColor = UIColor(named: K.BrandColors.lightPurple)
        }
        
        return cell
    }

    
    
}
//
//extension ChatViewController: UITableViewDelegate{
//    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
//        
//    }
//}
