//
//  EmployeeDetailViewController.swift
//  forwordDataPassing_Assignment
//
//  Created by Akshay Gaidhane on 31/08/25.
//

import UIKit

class EmployeeDetailViewController: UIViewController {
    
    var EmployeeContainer : Employee?
    
    @IBOutlet weak var empIDLabel: UILabel!
    @IBOutlet weak var empNameLabel: UILabel!
    @IBOutlet weak var empSalaryLabel: UILabel!
    
    
    override func viewDidLoad() {
        bindData()
        
    }
    
    func bindData(){
        guard let emp = EmployeeContainer else { return }
        empIDLabel.text = "ID: \(emp.empId)"
        empNameLabel.text = "Name: \(emp.empName)"
        empSalaryLabel.text = "Salary: ₹\(emp.empSalary)"
    }
    
}
