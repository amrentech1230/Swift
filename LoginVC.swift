//
//  LoginVC.swift
//  AlibyMobile
//
//  Created by Abdur Razaq on 08/01/2024.
//

import UIKit
import Amplify

class LoginVC: UIViewController {
    
    @IBOutlet weak var segmentedControl: UISegmentedControl!
    @IBOutlet weak var loginView: UIView!
    @IBOutlet weak var registerView: UIView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        self.navigationController?.navigationBar.isHidden = true
        segmentedControl.addTarget(self, action: #selector(segmentedControlValueChanged), for: .valueChanged)
        
    }
    override func viewWillAppear(_ animated: Bool) {
        segmentedControl.selectedSegmentIndex = 0
        registerView.isHidden = true
        loginView.isHidden = false
    }
    
    @objc func segmentedControlValueChanged() {
        // Get the selected segment's value
        let selectedSegmentIndex = segmentedControl.selectedSegmentIndex
        let selectedValue = segmentedControl.titleForSegment(at: selectedSegmentIndex)
        
        // Use the selected value as needed
        print("Selected value: \(selectedValue ?? "N/A")",selectedSegmentIndex)
        
        if selectedSegmentIndex == 0 {
            loginView.isHidden = false
            registerView.isHidden = true
        }else {
            loginView.isHidden = true
            registerView.isHidden = false
        }
        
    }
    
   
//    func getUserDetails() async{
//        // Assuming GetUserQuery is a GraphQLRequest<YourResponseType>
//        let query = GetUserQuery(phoneNumber: "+923320842020")
//
//        do {
//            let result = try await Amplify.API.query(request: query)
//            // Access the result as needed
//            print(result)
//        } catch {
//            // Handle any errors that occurred during the query
//            print("Error: \(error)")
//        }
//
//    }
  
    
    
//    func getUserData() async {
//        // Replace "YOUR_PHONE_NUMBER" with the actual phone number you want to query
//        let phoneNumber = "YOUR_PHONE_NUMBER"
//
//        let query = GetUserQuery(phoneNumber: phoneNumber)
//        let graphqlRequest = GraphQLRequest<Person>
//
//
//        let request = GraphQLRequest<GetUserQuery>(document: query)
//
//        do {
//            let result = try await Amplify.API.query(request: request)
//
//            switch result {
//            case .success(let response):
//                if let user = response.data?.getUser {
//                    // Handle the user data
//                    print("User Info:")
//                    print("Phone Number: \(user.phoneNumber)")
//                    print("Email: \(user.email ?? "N/A")")
//                    // Add other properties as needed
//                } else {
//                    print("No user data returned.")
//                }
//            case .failure(let error):
//                // Handle the error
//                print("Error: \(error)")
//            }
//        } catch let apiError as APIError {
//            // Handle APIError
//            print("Failed to query user data: \(apiError)")
//        } catch {
//            // Handle other errors
//            print("Unexpected error: \(error)")
//        }
//    }


    
    
}
struct Person: Decodable {
    let id: String
    let name: String
    // Other properties as needed
}
