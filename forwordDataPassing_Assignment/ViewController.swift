//
//  ViewController.swift
//  forwordDataPassing_Assignment
//
//  Created by Akshay Gaidhane on 31/08/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet weak var empIDTextField: UITextField!
    @IBOutlet weak var empNameTextField: UITextField!
    @IBOutlet weak var empSalaryTextField: UITextField!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    @IBAction func btnSubmitClicked(_ sender: UIButton) {
        
        guard let idText = empIDTextField.text,
              let empId = Int(idText),
              let empName = empNameTextField.text,
              let salaryText = empSalaryTextField.text,
              let empSalary = Double(salaryText) else {
                    print("Invalid Input")
                    return
                }
                
                let employee = Employee(empId: empId, empName: empName, empSalary: empSalary)
                
                if let detailVC = storyboard?.instantiateViewController(withIdentifier: "EmployeeDetailViewController") as? EmployeeDetailViewController {
                    detailVC.EmployeeContainer = employee
                    navigationController?.pushViewController(detailVC, animated: true)
                }
            }
        }
       
