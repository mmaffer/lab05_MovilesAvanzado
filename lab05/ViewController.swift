//
//  ViewController.swift
//  lab05
//
//  Created by Tecsup on 13/04/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var weigthTextField: UITextField!
    
    @IBOutlet weak var heightTextField: UITextField!
    
    @IBOutlet weak var resultLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        resultLabel.text = "Introduce tu peso y altura"
        
    }


    @IBAction func CalcularResultado(_ sender: Any) {
        //Obtener los valores de peso y altura
        let weight = Double(weigthTextField.text ?? "") ?? 0
        let height = Double(heightTextField.text ?? "") ?? 0
        
        //Verificar si los valores de entrada son validos
        if weight == 0 || height == 0 {
            resultLabel.text = "Por favor, ingresa valores validos"
            return
        }
        
        //Calcular el IMC (usamos la formula estandar)
        let bmi = weight / (height * height)
        
        //Determinar si el peso es adecuado segun el IMC
        var status = ""
        if bmi < 18.5 {
            status = "Bajo peso"
        } else if bmi < 24.9 {
            status = "Peso normal"
        }else if bmi < 29.9 {
            status = "Sobrepeso"
        }else {
            status = "Obesidad"
        }
        
        //Mostrar el resultado
        resultLabel.text = "IMC: \(String(format: "%.2f", bmi)) - \(status)"
    }
}

