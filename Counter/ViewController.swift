//
//  ViewController.swift
//  Counter
//
//  Created by Mikita Ivanou on 18.10.25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var operationsHistory: UITextView!
    @IBOutlet weak var pointView: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()}
    var counter = 0
    func operation(sign: String) {
        
        let date = Date()
        let formatter: DateFormatter  = {
            let f = DateFormatter()
            f.dateFormat = "yyyy-MM-dd HH:mm:ss"
            return f
        }()
        let dateString = formatter.string(from: date)
        let range = NSMakeRange(operationsHistory.text.count - 1, 1)
        switch sign {
        case "++":
            counter += 1
            pointView.text = "Значение счетчика: \(counter)"
            
        case "+":
            counter += 1
            pointView.text = " Значение счетчика: \(counter)"
            operationsHistory.text += "\n\(dateString): значение изменено на +1"
            operationsHistory.scrollRangeToVisible(range)
            
        case "-":
            guard counter > 0 else {
                operationsHistory.text += "\n\(dateString) попытка уменьшить значение счётчика ниже 0"
                operationsHistory.scrollRangeToVisible(range)
                return
            }
            counter -= 1
            pointView.text = " Значение счетчика: \(counter)"
            operationsHistory.text += "\n\(dateString): значение изменено на -1"
            operationsHistory.scrollRangeToVisible(range)
            
        case "!":
            counter = 0
            pointView.text = " Значение счетчика: 0"
            operationsHistory.text += "\n\(dateString): значение сброшено"
            operationsHistory.scrollRangeToVisible(range)
            
        default: break
        }
    }
    
    @IBAction func deletePoint(_ sender: Any) {
        operation(sign: "-")
    }
    
    @IBAction func addPointAdditional(_ sender: Any) {
        operation(sign: "+")
    }
    
    @IBAction func resetPoint(_ sender: Any) {
        operation(sign: "!")
    }
    
    @IBAction func addPointMain(_ sender: Any) {
        operation(sign: "++")
    }
}
