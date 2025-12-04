//
//  RegisterationVerificationCodeVC.swift
//  AlibyMobile
//
//  Created by Abdur Razaq on 12/01/2024.
//

import UIKit
import iLoader

class RegisterationVerificationCodeVC: UIViewController, UITextFieldDelegate {
    
    
    @IBOutlet weak var codeTextField1: BackspaceDetectingTextField!
    @IBOutlet weak var codeTextField2: BackspaceDetectingTextField!
    @IBOutlet weak var codeTextField3: BackspaceDetectingTextField!
    @IBOutlet weak var codeTextField4: BackspaceDetectingTextField!
    @IBOutlet weak var codeTextField5: BackspaceDetectingTextField!
    @IBOutlet weak var codeTextField6: BackspaceDetectingTextField!
    
    @IBOutlet weak var btnCofirmCode: UIButton!
    @IBOutlet weak var btnResendCode: UIButton!
    
    @IBOutlet weak var lblPhoneNumber: UILabel!
    
    var countdownTimer: Timer?
    var secondsRemaining = 20
    var lblEmailtxt: String?
    var otp: Int?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        
        let codeTextFields = [codeTextField1, codeTextField2, codeTextField3, codeTextField4,codeTextField5,codeTextField6]
        for textField in codeTextFields {
            textField?.delegate = self
            textField?.backspaceDelegate = self
            textField?.addTarget(self, action: #selector(textFieldDidChange(_:)), for: .editingChanged)
            textField?.keyboardType = .numberPad
        }
        
        disableCofirmCodeBtn()
        disableResendCodeBtn()
        settingNavigationbar()
        settingLayout()
        startTimer()
        
    }
    @objc func textFieldDidChange(_ textField: UITextField) {
        // Move to the next text field when a digit is entered
        self.checkIfAllFieldsFilled()
           if let text = textField.text, text.count > 1 {
               switch textField {
               case codeTextField1:
                   codeTextField1.text = String(text[text.index(before: text.endIndex)])
                   codeTextField2.becomeFirstResponder()
               case codeTextField2:
                   codeTextField2.text = String(text[text.index(before: text.endIndex)])
                   codeTextField3.becomeFirstResponder()
               case codeTextField3:
                   codeTextField3.text = String(text[text.index(before: text.endIndex)])
                   codeTextField4.becomeFirstResponder()
               case codeTextField4:
                   codeTextField4.text = String(text[text.index(before: text.endIndex)])
                   codeTextField5.becomeFirstResponder()
               case codeTextField5:
                   codeTextField5.text = String(text[text.index(before: text.endIndex)])
                   codeTextField6.becomeFirstResponder()
               case codeTextField6:
                   codeTextField6.text = String(text[text.index(before: text.endIndex)])
               default:
                   break
               }
           }

           // Move to the next text field when a digit is entered
           if let text = textField.text, text.count == 1 {
               switch textField {
               case codeTextField1:
                   codeTextField2.text = ""
                   codeTextField2.becomeFirstResponder()
               case codeTextField2:
                   codeTextField3.text = ""
                   codeTextField3.becomeFirstResponder()
               case codeTextField3:
                   codeTextField4.text = ""
                   codeTextField4.becomeFirstResponder()
               case codeTextField4:
                   codeTextField5.text = ""
                   codeTextField5.becomeFirstResponder()
               case codeTextField5:
                   codeTextField6.text = ""
                   codeTextField6.becomeFirstResponder()
               case codeTextField6:
                   codeTextField6.resignFirstResponder()
                   // You can perform verification here
                   //MARK: guard check for all the textfield are filled
                   // self.checkIfAllFieldsFilled()
               default:
                   break
               }
           }
    }
    func getCode() -> Int? {
        let codeString = codeTextField1.text! +
        codeTextField2.text! +
        codeTextField3.text! +
        codeTextField4.text! +
        codeTextField5.text! +
        codeTextField6.text!
        
        return Int(codeString)
    }
    func checkIfAllFieldsFilled() {
        guard
            let text1 = codeTextField1.text, !text1.isEmpty,
            let text2 = codeTextField2.text, !text2.isEmpty,
            let text3 = codeTextField3.text, !text3.isEmpty,
            let text4 = codeTextField4.text, !text4.isEmpty,
            let text5 = codeTextField5.text, !text5.isEmpty,
            let text6 = codeTextField6.text, !text6.isEmpty
        else {
            // Not all fields are filled, handle accordingly
            self.disableCofirmCodeBtn()
            print("Please fill in all fields")
            return
        }
        
        // All fields are filled, you can proceed with further processing
        print("Processing verification")
        guard let code = getCode() else {
            // Not all fields are filled, or the code is not a valid integer
            disableCofirmCodeBtn()
            print("Please fill in all fields with valid numbers")
            return
        }
        print("Processing verification with code: \(code)")
        self.otp = code
        self.enableCofirmCodeBtn()
    }
    
    func enableCofirmCodeBtn(){
        btnCofirmCode.isEnabled = true
        btnCofirmCode.backgroundColor = ColorManager.forgotBtnBackgroundEnabled
        btnCofirmCode.titleLabel?.textColor = .white
    }
    func disableCofirmCodeBtn(){
        btnCofirmCode.isEnabled = false
        btnCofirmCode.backgroundColor = ColorManager.forgotBtnBackgroundDisabled
        btnCofirmCode.setTitleColor(ColorManager.forgotBtnLabelColorDisabled, for: .disabled)
    }
    func enableResendCodeBtn(){
        btnResendCode.isEnabled = true
        btnResendCode.setTitle("Resend Code", for: .normal)
        btnResendCode.backgroundColor = ColorManager.forgotBtnBackgroundEnabled
        btnResendCode.titleLabel?.textColor = .white
    }
    func disableResendCodeBtn(){
        btnResendCode.isEnabled = false
        btnResendCode.backgroundColor = ColorManager.forgotBtnBackgroundDisabled
        btnResendCode.setTitleColor(ColorManager.forgotBtnLabelColorDisabled, for: .disabled)
    }
    func startTimer() {
        // Invalidate any existing timer
        countdownTimer?.invalidate()
        
        // Set the initial seconds remaining
        secondsRemaining = 20
        
        // Start a new timer that fires every second
        countdownTimer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(updateTimer), userInfo: nil, repeats: true)
    }
    
    @objc func updateTimer() {
        DispatchQueue.main.async {
            // Decrement the seconds remaining
            self.secondsRemaining -= 1
            
            // Update the timer label on the button
            
            let minutes = self.secondsRemaining / 60
            let seconds = self.secondsRemaining % 60
            let timerText = String(format: "Resend Code in: %02d:%02d", minutes, seconds)
            self.btnResendCode.setTitle(timerText, for: .normal)
            
            // Check if the timer has reached zero
            if self.secondsRemaining == 0 {
                // Disable the timer and enable the "Resend Code" button
                self.countdownTimer?.invalidate()
                self.enableResendCodeBtn()
            }
        }
    }
    
    func settingLayout(){
        
        lblPhoneNumber.text = lblEmailtxt
        
        codeTextField1.layer.borderWidth = 0.7
        codeTextField1.layer.cornerRadius = 10
        codeTextField1.layer.borderColor = ColorManager.codeTextFieldBorderColor.cgColor
        
        codeTextField2.layer.borderWidth = 0.7
        codeTextField2.layer.cornerRadius = 10
        codeTextField2.layer.borderColor = ColorManager.codeTextFieldBorderColor.cgColor
        
        codeTextField3.layer.borderWidth = 0.7
        codeTextField3.layer.cornerRadius = 10
        codeTextField3.layer.borderColor = ColorManager.codeTextFieldBorderColor.cgColor
        
        codeTextField4.layer.borderWidth = 0.7
        codeTextField4.layer.cornerRadius = 10
        codeTextField4.layer.borderColor = ColorManager.codeTextFieldBorderColor.cgColor
        
        codeTextField5.layer.borderWidth = 0.7
        codeTextField5.layer.cornerRadius = 10
        codeTextField5.layer.borderColor = ColorManager.codeTextFieldBorderColor.cgColor
        
        codeTextField6.layer.borderWidth = 0.7
        codeTextField6.layer.cornerRadius = 10
        codeTextField6.layer.borderColor = ColorManager.codeTextFieldBorderColor.cgColor
        
        
        btnCofirmCode.layer.cornerRadius = btnCofirmCode.layer.frame.height / 2
        
        btnResendCode.layer.cornerRadius = btnResendCode.layer.frame.height / 2
    }
    
    func settingNavigationbar(){
        self.navigationController?.navigationBar.isHidden = false
        let titleLabel = UILabel()
        titleLabel.text = "Account Verification"
        titleLabel.textAlignment = .center
        titleLabel.textColor = .black // Customize the color as needed
        titleLabel.font = UIFont(name: "Inter-Medium", size: 18) // Customize the font as needed
        
        self.navigationItem.titleView = titleLabel
        //  self.navigationController?.navigationItem.title = "Reset Password"
        self.navigationController?.navigationBar.tintColor = .black
        
    }
    
    @IBAction func btnConfirmCode(_ sender: UIButton) {
        //MARK: loading animation for api calling or starting timer with screen disable untill timer
        verifyOTP(phoneNumber: lblEmailtxt ?? "", otp: otp ?? 0)
        
        
    }
    func presentCreateAccountCV() {
        self.checkIfAllFieldsFilled()
        //MARK: Register User VC
        let createAccountCV = CreateAccountCV(nibName: "CreateAccountCV", bundle: nil)
        navigationController?.pushViewController(createAccountCV, animated: true)
    }
    
    func verifyOTP(phoneNumber:String,otp:Int){
        iLoader.shared.show()
        PostAPIManager.makePostRequest(endpoint: .verifiyOTPEndPoint, phoneNumber: "", bodyData: PostAPIManager.BodyData.verifyOTP(phoneNumber: phoneNumber, OTP: otp, deliveryMethod: "SMS")) { message, error in
            if let message = message {
                print("Success! Message: \(message)")
                iLoader.shared.hide()
                if message == "Invalid OTP" {
                    AlertManager.showAlert(on: self, withTitle: "Error", message: message)
                }else{
                    //MARK: show alert and move to next screen
                    self.presentUserDetailPage(phoneNumber: phoneNumber)
                }
            } else if let error = error {
                print("Error: \(error)")
                //MARK: error show as in popup and resend code
                AlertManager.showAlert(on: self, withTitle: "Error", message: "Unable to send the code please try again")
            }
        }
    }
    func presentUserDetailPage(phoneNumber:String) {
        
        //MARK: Register Verfication VC
        DispatchQueue.main.async {
            let CreateAccountCV = CreateAccountCV(nibName: "CreateAccountCV", bundle: nil)
            CreateAccountCV.phoneNumberTxt = phoneNumber
            self.navigationController?.pushViewController(CreateAccountCV, animated: true)
        }
    }
    
    @IBAction func btnresendCode(_ sender: UIButton) {
        disableResendCodeBtn()
        startTimer()
        makePostResquest(phoneNumber: lblEmailtxt ?? "")
        
    }
    func makePostResquest(phoneNumber:String){
        PostAPIManager.makePostRequest(endpoint: .sendOTPEndPoint, phoneNumber: phoneNumber, bodyData: PostAPIManager.BodyData.sendOTP(phoneNumber: phoneNumber, deliveryMethod: "SMS")) { message, error in
            if let message = message {
                print("Success! Message: \(message)")
                iLoader.shared.hide()
                //MARK: show alert and move to next screen
                // self.presentRegisterationVerificationCodeVC(phoneNumber: phoneNumber)
            } else if let error = error {
                print("Error: \(error)")
                //MARK: error show as in popup and resend code
            }
        }
    }
}

extension RegisterationVerificationCodeVC: BackspaceDetectingDelegate {
    func textFieldDidHitBackspace(_ textField: UITextField) {
        // If current field is empty → move to previous field
        if textField.text?.isEmpty ?? true {
            switch textField {
            case codeTextField2:
                codeTextField1.becomeFirstResponder()
            case codeTextField3:
                codeTextField2.becomeFirstResponder()
            case codeTextField4:
                codeTextField3.becomeFirstResponder()
            case codeTextField5:
                codeTextField4.becomeFirstResponder()
            case codeTextField6:
                codeTextField5.becomeFirstResponder()
            default:
                break
            }
        }
    }
}
