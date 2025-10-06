//
//  SecondViewController.swift
//  030_08_25_ForwardDataPassing_Assingment
//
//  Created by Mac on 30/08/25.
//

import UIKit

class SecondViewController: UIViewController {

    @IBOutlet weak var empIdLbl: UILabel!
    @IBOutlet weak var empNameLbl: UILabel!
    @IBOutlet weak var empSalaryLbl: UILabel!
    
    var employeeContainer : Employee?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        bindData()
    }
    
    func bindData(){
        self.empIdLbl.text = employeeContainer?.empId
        self.empNameLbl.text = employeeContainer?.empName
        self.empSalaryLbl.text = employeeContainer?.empSalary
    }
}
