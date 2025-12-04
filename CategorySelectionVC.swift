//
//  CategorySelectionVC.swift
//  AlibyMobile
//
//  Created by Abdur Razaq on 15/01/2024.
//

import UIKit
import iLoader

class CategorySelectionVC: UIViewController, UICollectionViewDataSource, UICollectionViewDelegate {
    
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var continueButton: UIButton!
    
    let words = ["Apple", "Banana", "Cherry", "Date", "Elderberry", "Fig", "Grape","Apple", "Banana", "Cherry", "Date", "Elderberry", "Fig", "Grape","Apple", "Banana", "Cherry", "Date", "Elderberry", "Fig", "Grape"]
    var selectedWords: [String] = []
    var selectedIndices: Set<Int> = []
    var selectedIDs: Set<String> = []
    let keychainManager = KeychainManager()
    var dataSource:[CatItemCategory] = []
    var phoneNumberTxt: String?
    let signInViewModel = SignInViewModel()
    // boolean to check if category selection is called from home screen
    var fromHomeScreen = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set up the collection view
        let nib = UINib(nibName: "CategoryPostSingUpCVC", bundle: nil)
        collectionView.register(nib, forCellWithReuseIdentifier: "CategoryPostSingUpCVC")
        
        
        collectionView.delegate = self
        collectionView.dataSource = self
        // Allow multiple selection
        collectionView.allowsMultipleSelection = true
        
        // Optional: Set up flow layout
        let columnLayout = CustomViewFlowLayout()
        if #available(iOS 10.0, *) {
            columnLayout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        } else {
            columnLayout.estimatedItemSize = CGSize(width: 41, height: 41)
        }
        collectionView.collectionViewLayout = columnLayout
        
        Task{
            await self.getAllCategories()
        }
        
        settingLayout()
        updateContinueButtonState()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.tabBarController?.tabBar.isHidden = true
        self.navigationController?.navigationBar.isHidden = true
    }
    
    func getAllCategories()async{
        let userID = keychainManager.retrieveUserID()
        await APIManager.getCustomQueries(showLoader: true, params: [:], apiNam: .cognitoMode, customQuery: .listAllCategories, responseType: AllCategoriesModel.self) { result in
            switch result {
            case .success(let response):
                // Handle the success
                iLoader.shared.hide()
                // self.settingUserResponse(response: response,phoneNumber:phoneNumber)
                //  print(response)
                self.dataSource = response.listCategories?.items ?? []
                DispatchQueue.main.async {
                    self.collectionView.reloadData()
                }
                
            case .failure(let error):
                // Handle the failure
                iLoader.shared.hide()
                print(error)
            }
        }
    }

    
    func updateCatIDsInDB(ids: [String])async{
        let phoneNumber = phoneNumberTxt ?? ""
        let params = ["categoryIds":ids,
                      "userPhoneNumber":phoneNumber
        ] as [String : Any]
        await APIManagerMutation.performCustomMutation(showLoader: true, params: params, apiNam: .cognitoMode, customMutation: .updateBulkCategories, responseType: CategoryUpdateResponse.self) { result in
            switch result {
            case .success(let response):
                // Handle the success
                iLoader.shared.hide()
                print(response)
                UserDefaults.standard.set(true, forKey: UserDefaultKeys.interests)
                self.showAlertEithAction(withTitle: "Congratulations!", message: "Your categories has been updated successfully.") {
                    //  Action to perform when "OK" is tapped
                    //                                        let (emails,password) = self.keychainManager.retrieveCredentials()
                    //                                        self.keychainManager.clearCredentials()
                    //                    self.keychainManager.saveCredentials(username: email , password: password ?? "")
                    //                    UserManager.shared.newUser?.email = email
                    DispatchQueue.main.async {
                        if self.fromHomeScreen {
                            self.navigationController?.popViewController(animated: true)
                        } else {
                            self.handleHomScreen()
                        }
                    }
                }
                
            case .failure(let error):
                // Handle the failure
                iLoader.shared.hide()
                print(error)
            }
        }
    }
    
    
    
    @IBAction func btnContinue(_ sender: UIButton) {
        let arrayOfStrings = Array(selectedIDs)
        print(arrayOfStrings)
        Task {
            await self.updateCatIDsInDB(ids: arrayOfStrings)
        }
    }

    func settingLayout() {
        continueButton.layer.cornerRadius = continueButton.frame.height / 2
        updateContinueButtonState() // Initial button state update
    }

    // Function to update the continue button state
    func updateContinueButtonState() {
        continueButton.isEnabled = !selectedIDs.isEmpty
    }

    // MARK: UICollectionViewDataSource

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return dataSource.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CategoryPostSingUpCVC", for: indexPath) as! CategoryPostSingUpCVC
        // Configure the cell
        let word = dataSource[indexPath.item].name ?? ""
        cell.wordLabel.text = word

        // Set background color based on selection
        let isSelected = selectedIndices.contains(indexPath.item)
        cell.configure(withWord: word, isSelected: isSelected)

        return cell
    }

    // MARK: - UICollectionViewDelegate

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let selectedItem = dataSource[indexPath.item]
        if selectedIndices.contains(indexPath.item) {
            // Deselect if already selected
            selectedIndices.remove(indexPath.item)
            selectedIDs.remove(selectedItem.id ?? "")
        } else {
            // Select if not selected
            selectedIndices.insert(indexPath.item)
            selectedIDs.insert(selectedItem.id ?? "")
        }
        
        updateCellSelectionState(at: indexPath)
        updateContinueButtonState() // Update button state after selection
        print("selectedIDs::: \(selectedIDs)")
    }

    func collectionView(_ collectionView: UICollectionView, didDeselectItemAt indexPath: IndexPath) {
        let selectedItem = dataSource[indexPath.item]
        selectedIndices.remove(indexPath.item)
        selectedIDs.remove(selectedItem.id ?? "")
        
        updateCellSelectionState(at: indexPath)
        updateContinueButtonState() // Update button state after deselection
    }

    func updateCellSelectionState(at indexPath: IndexPath) {
        if let cell = collectionView.cellForItem(at: indexPath) as? CategoryPostSingUpCVC {
            let word = dataSource[indexPath.item].name ?? ""
            let isSelected = selectedIndices.contains(indexPath.item)
            cell.configure(withWord: word, isSelected: isSelected)
        }
    }

    func showAlertEithAction(withTitle title: String, message: String, okActionHandler: (() -> Void)? = nil) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
            // Call the completion handler when "OK" is tapped
            okActionHandler?()
        }
        alertController.addAction(okAction)
        
        // Ensure that the presentation is on the main thread
        DispatchQueue.main.async {
            self.present(alertController, animated: true, completion: nil)
        }
    }
    
    func handleHomScreen(){
        let storyboard = UIStoryboard(name: "HomeScreenStoryBoard", bundle: nil)
        DispatchQueue.main.async {
            if let tabBarController = storyboard.instantiateViewController(identifier: "TabbarController") as? UITabBarController {
                tabBarController.modalPresentationStyle = .fullScreen // or any other presentation style you prefer
                self.present(tabBarController, animated: true, completion: nil)
            }
        }
    }
}
