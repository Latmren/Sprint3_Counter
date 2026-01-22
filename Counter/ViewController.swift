//
//  ViewController.swift
//  Counter
//
//  Created by Dmitry Zherebyatnikov on 20.01.2026.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak private var counterHistoryText: UITextView!
    @IBOutlet weak private var counterLabel: UILabel!
    @IBOutlet weak private var counterUpButton: UIButton!
    @IBOutlet weak private var counterDownButton: UIButton!
    @IBOutlet weak private var counterResetButton: UIButton!
    
    private var counter: Int = 0
    private var counterStep: Int = 1
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        updateCounterLabel()
        counterHistoryText.text = "История изменений:\n"
    }
    
    private func updateHistoryText(_ text: String) {
        
        let formatter = DateFormatter()
        formatter.dateFormat = "[yy/MM/dd HH:mm]"
        let now = formatter.string(from: Date())
        
        counterHistoryText.text += "\(now): \(text)\n"
        
        if counterHistoryText.contentSize.height > counterHistoryText.bounds.size.height {
            let height = counterHistoryText.contentSize.height  - counterHistoryText.bounds.size.height
            counterHistoryText.contentOffset.y = height
        }
    }
    
    private func updateCounterLabel() {
        counterLabel.text = "Значение счётчика: \n\(counter)"
    }
    
    @IBAction private func incrementalAction(_ sender: Any) {
        counter += counterStep
        updateCounterLabel()
        updateHistoryText("значение изменено на +\(counterStep)")
    }
    
    @IBAction private func decrementalAction(_ sender: Any) {
        if counter > 0 {
            counter -= counterStep
            updateCounterLabel()
            updateHistoryText("значение изменено на -\(counterStep)")
        }
        else {
            updateHistoryText("попытка уменьшить значение счётчика ниже 0")
        }
    }
    
    @IBAction private func resetAction(_ sender: Any) {
        counter = 0
        updateCounterLabel()
        updateHistoryText("значение сброшено")
    }
}

