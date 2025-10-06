//
//  ViewController.swift
//  030_08_25_ForwardDataPassing_Assingment
//
//  Created by Mac on 30/08/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var empIdTxt: UITextField!
    @IBOutlet weak var empName: UITextField!
    @IBOutlet weak var empSalary: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }

    @IBAction func submitBtn(_ sender: UIButton) {
        let secondViewController = self.storyboard?.instantiateViewController(withIdentifier: "SecondViewController") as! SecondViewController
        
        let extractedId = empIdTxt.text
        let extractedName = empName.text
        let extractedSalary = empSalary.text
        
        let employee = Employee(empId: extractedId!, empName: extractedName!, empSalary: extractedSalary!)
        
        secondViewController.employeeContainer = employee
        
        self.navigationController?.pushViewController(secondViewController, animated: true)
    }
}

