//
//  calcViewController.swift
//  BMI Calculator
//
//  Created by AhmadALshafei on 7/19/25.
//  Copyright © 2025 Angela Yu. All rights reserved.
//

import UIKit

class calcViewController: UIViewController {

    @IBOutlet weak var resultLabel: UILabel!
    var bmi: Double = 0.0
    
    @IBOutlet weak var yourResLabel: UILabel!
    
    @IBOutlet weak var masegLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        updateResultLabel()
    }
    var advice = ""

    func updateResultLabel() {
        resultLabel.text = String(format: "%.2f", bmi)
        switch bmi {
        case ..<18.5:
            advice = "Underweight: Eat more calories and focus on healthy proteins and carbohydrates."
            masegLabel.text = advice
            yourResLabel.textColor = .systemYellow
            resultLabel.textColor = .systemYellow
            masegLabel.textColor = .systemYellow
        case 18.5..<25:
            advice = "Normal weight: Maintain your current diet and do regular exercise."
            masegLabel.text = advice
            yourResLabel.textColor = .green
            resultLabel.textColor = .green
            masegLabel.textColor = .green

        case 25..<30:
            advice = "Overweight: Reduce fats and sugars, and increase daily activity."
            masegLabel.text = advice
            yourResLabel.textColor = .systemOrange
            resultLabel.textColor = .systemOrange
            masegLabel.textColor = .systemOrange

        default:
            advice = "Obese: Consult your doctor to plan a healthy diet and exercise routine to gradually reduce weight."
            masegLabel.text = advice
            yourResLabel.textColor = .systemRed
            resultLabel.textColor = .systemRed
            masegLabel.textColor = .systemRed

        }
    }
    @IBAction func reCalcButton(_ sender: UIButton) {
        navigationController?.popViewController(animated: true)
    }
    
}
