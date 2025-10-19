//
//  ViewController.swift
//  Counter
//
//  Created by Mikita Ivanou on 18.10.25.
//

import UIKit

class ViewController: UIViewController {
var counter = 0
let date = Date()
let formatter: DateFormatter  = {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return f
    }()
    
    
    @IBOutlet weak var operationsHistory: UITextView!
    
    @IBAction func deletePoint(_ sender: Any) {
        guard counter > 0 else {  let dateString = formatter.string(from: Date())
            operationsHistory.text += "\n\(dateString) попытка уменьшить значение счётчика ниже 0"
            let range = NSMakeRange(operationsHistory.text.count - 1, 1)
            operationsHistory.scrollRangeToVisible(range)
            return
        }
        counter -= 1
        pointView.text = " Значение счетчика: \(counter)"
        let dateString = formatter.string(from: Date())
        operationsHistory.text += "\n\(dateString): значение изменено на -1"
        let range = NSMakeRange(operationsHistory.text.count - 1, 1)
        operationsHistory.scrollRangeToVisible(range)
    }
    
    
    
    @IBAction func addPointAdditional(_ sender: Any) {
        counter += 1
        pointView.text = " Значение счетчика: \(counter)"
        let dateString = formatter.string(from: Date())
        operationsHistory.text += "\n\(dateString): значение изменено на +1"
        let range = NSMakeRange(operationsHistory.text.count - 1, 1)
        operationsHistory.scrollRangeToVisible(range)
    }
    
    
    @IBAction func resetPoint(_ sender: Any) {
        counter = 0
        pointView.text = " Значение счетчика: 0"
        let dateString = formatter.string(from: Date())
        operationsHistory.text += "\n\(dateString): значение сброшено"
        let range = NSMakeRange(operationsHistory.text.count - 1, 1)
        operationsHistory.scrollRangeToVisible(range)
    }
    
    @IBOutlet weak var pointView: UILabel!
    
    @IBAction func addPointMain(_ sender: Any) {
        counter += 1
        pointView.text = "Значение счетчика: \(counter)"
    }
  
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }


}

