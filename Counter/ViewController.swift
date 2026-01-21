//
//  ViewController.swift
//  Counter
//
//  Created by Dmitry Zherebyatnikov on 20.01.2026.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var counterHistoryText: UITextView!
    @IBOutlet weak var counterLabel: UILabel!
    @IBOutlet weak var counterUpButton: UIButton!
    @IBOutlet weak var counterDownButton: UIButton!
    @IBOutlet weak var counterResetButton: UIButton!
    
    private var counter: Int = 0
    private var counterStep: Int = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateCounterLabel()
        counterHistoryText.text = "История изменений:\n"
        // Do any additional setup after loading the view.
        // Some comment, to make initial commit
    }
    
    private func updateHistoryText(_ text: String) {
        let formatter = DateFormatter()
        formatter.dateFormat = "[yy/MM/dd HH:mm]"
        let now = formatter.string(from: Date())
        counterHistoryText.text += "\(now): \(text)\n"
        if  counterHistoryText.contentSize.height > counterHistoryText.bounds.size.height
        {counterHistoryText.contentOffset.y = counterHistoryText.contentSize.height  - counterHistoryText.bounds.size.height
        }
    }
    
    private func updateCounterLabel() {
        counterLabel.text = "Значение счётчика: \n\(counter)"
    }
    
    @IBAction func IncrementalAction(_ sender: Any) {
        counter += counterStep
        updateCounterLabel()
        updateHistoryText("значение изменено на +\(counterStep)")
    }
    
    @IBAction func DecrementalAction(_ sender: Any) {
        if counter > 0 {
            counter -= counterStep
            updateCounterLabel()
            updateHistoryText("значение изменено на -\(counterStep)")
        }
        else {
            updateHistoryText("попытка уменьшить значение счётчика ниже 0")
        }
    }
    
    @IBAction func ResetAction(_ sender: Any) {
        counter = 0
        updateCounterLabel()
        updateHistoryText("значение сброшено")
    }
}

