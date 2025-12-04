//
//  NewPasswordVC.swift
//  AlibyMobile
//
//  Created by Abdur Razaq on 10/01/2024.
//

import UIKit

class NewPasswordVC: UIViewController, UITextFieldDelegate {
    
    
    @IBOutlet weak var passwordTF: UITextField!
    @IBOutlet weak var rePasswordTF: UITextField!
    @IBOutlet weak var btnConfirmPassword: UIButton!
    @IBOutlet weak var lblDescription: UILabel!
    
    var lblEmailtxt: String?
    var otpCode: String?
    let confirmPasswordViewModel = ConfirmResetPasswordViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        passwordTF.delegate = self
        rePasswordTF.delegate = self
        passwordTF.becomeFirstResponder()
        settingNavigationbar()
        settingLayout()
        let tapGestureforHideKeyboard = UITapGestureRecognizer(target: self, action: #selector(hideKeyboard))
        view.addGestureRecognizer(tapGestureforHideKeyboard)
    }
    @objc func hideKeyboard() {
           // Resign first responder from all text fields to hide the keyboard
        passwordTF.resignFirstResponder()
        rePasswordTF.resignFirstResponder()
       }
    
    
    
    
    func settingNavigationbar(){
        self.navigationController?.navigationBar.isHidden = false
        let titleLabel = UILabel()
        titleLabel.text = "New Password"
        titleLabel.textAlignment = .center
        titleLabel.textColor = .black // Customize the color as needed
        titleLabel.font = UIFont(name: "Inter-Medium", size: 18) // Customize the font as needed
        
        self.navigationItem.titleView = titleLabel
        //  self.navigationController?.navigationItem.title = "Reset Password"
        self.navigationController?.navigationBar.tintColor = .black
        
    }
    func settingLayout(){
        
        passwordTF.layer.borderWidth = 0.7
        passwordTF.layer.cornerRadius = 10
        passwordTF.setLeftPaddingPoints(10)
        passwordTF.setRightPaddingPoints(5)
        passwordTF.layer.borderColor = ColorManager.codeTextFieldBorderColor.cgColor
        
        rePasswordTF.layer.borderWidth = 0.7
        rePasswordTF.layer.cornerRadius = 10
        rePasswordTF.setLeftPaddingPoints(10)
        rePasswordTF.setRightPaddingPoints(5)
        rePasswordTF.layer.borderColor = ColorManager.codeTextFieldBorderColor.cgColor
        
        
        btnConfirmPassword.layer.cornerRadius = btnConfirmPassword.layer.frame.height / 2
        
        
    }
    func enableConfirmPasswordBtn(){
        btnConfirmPassword.isEnabled = true
        btnConfirmPassword.backgroundColor = ColorManager.forgotBtnBackgroundEnabled
        btnConfirmPassword.titleLabel?.textColor = .white
    }
    func disableConfirmPasswordBtn(){
        btnConfirmPassword.isEnabled = false
        btnConfirmPassword.backgroundColor = ColorManager.forgotBtnBackgroundDisabled
        btnConfirmPassword.setTitleColor(ColorManager.forgotBtnLabelColorDisabled, for: .disabled)
    }
    func validatePasswords() {
        guard let passwordText = passwordTF.text, let rePasswordText = rePasswordTF.text else {
            disableConfirmPasswordBtn()
            return
        }
        
        if passwordText.isEmpty || rePasswordText.isEmpty {
            disableConfirmPasswordBtn()
            return
        }
        
        if PasswordValidator.isValidPassword(passwordText) && PasswordValidator.isValidPassword(rePasswordText) {
            if passwordText == rePasswordText {
                // Passwords match
                lblDescription.textColor = ColorManager.forgotBtnLabelColorDisabled
                passwordTF.layer.borderColor = ColorManager.forgotBtnLabelColorDisabled.cgColor
                rePasswordTF.layer.borderColor = ColorManager.forgotBtnLabelColorDisabled.cgColor
                enableConfirmPasswordBtn()
            } else {
                // Passwords don't match
                passwordTF.layer.borderColor = ColorManager.errorLabelColor.cgColor
                rePasswordTF.layer.borderColor = ColorManager.errorLabelColor.cgColor
                disableConfirmPasswordBtn()
            }
        } else {
            // At least one password is not valid
            lblDescription.textColor = ColorManager.errorLabelColor
            passwordTF.layer.borderColor = ColorManager.errorLabelColor.cgColor
            rePasswordTF.layer.borderColor = ColorManager.errorLabelColor.cgColor
            disableConfirmPasswordBtn()
        }
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        // Your existing code for handling text changes

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            self.validatePasswords()
            }

        return true
    }

    
    @IBAction func btnConfirmPassword(_ sender: UIButton) {
        //Navigate to HomeScreen VC
        guard let password = passwordTF.text, !password.isEmpty else {return}
        Task {
            await confirmPassword(username:lblEmailtxt ?? "",newpassword:password,otp:otpCode ?? "")
        }
    }
    
    func confirmPassword(username:String,newpassword:String,otp:String) async {
       await confirmPasswordViewModel.confirmResetPassword(username: username, newPassword: newpassword, confirmationCode: otp) { result in
           switch result {
           case .success:
               // Handle success case
               print("Password reset confirmed successfully")
               AlertManager.showAlert(on: self, withTitle: "Congratulations", message: "Password reset confirmed successfully")
               //MARK: move to main screen
               DispatchQueue.main.async {
               if let navigationController = self.navigationController {
                   navigationController.popToRootViewController(animated: true)
               }
           }
           case .failure(let confirmResetPasswordError):
               // Handle specific error cases
               switch confirmResetPasswordError {
               case .authError(let authError):
                   print("AuthError during confirmResetPassword: \(authError)")
                   AlertManager.showAlert(on: self, withTitle: "Error", message: "\(authError.errorDescription)")
                   // Handle auth error
               case .unexpectedError(let unexpectedError):
                   print("Unexpected error during confirmResetPassword: \(unexpectedError)")
                   AlertManager.showAlert(on: self, withTitle: "Error", message: "\(unexpectedError.localizedDescription)")
                   // Handle unexpected error
               }
           }
       }
   }
}
