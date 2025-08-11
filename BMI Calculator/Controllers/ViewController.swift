//
//  Untitled.swift
//  BMI Calculator
//
//  Created by AhmadALshafei on 7/19/25.
//  Copyright © 2025 Angela Yu. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    
    @IBOutlet weak var heightLabel: UILabel!
    
    @IBOutlet weak var weightLabel: UILabel!
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        height = "1.50"
        weight = 100
    }
    var height : String = "0"
    var weight : Int = 0
    var bmi: Double = 0

    @IBAction func heightSlider(_ sender: UISlider) {
        height = String(format: "%.2f", sender.value)
        heightLabel.text = "\(height)m"
    }
    
    @IBAction func weightSlider(_ sender: UISlider) {
        weight = Int((sender.value).rounded())
        weightLabel.text = "\(weight)kg"

    }
    
    @IBAction func calcBotton(_ sender: UIButton) {
        if let heightInDouble = Double(height) {
            bmi = Double(weight) / pow(heightInDouble, 2)
            print(String(format: "BMI = %.2f", bmi))
//            performSegue(withIdentifier: "goToResult", sender: self)

        } else {
            print("Invalid height value")
        }

    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResult" {
            let destinationVC = segue.destination as! calcViewController
            destinationVC.bmi = bmi
        }
    }

    
    
    
}

