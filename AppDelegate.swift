//
//  AppDelegate.swift
//  AlibyMobile
//
//  Created by Abdur Razaq on 02/01/2024.
//

import UIKit
import IQKeyboardManagerSwift
import Amplify
import AWSAPIPlugin
import AWSDataStorePlugin
import AWSCognitoAuthPlugin
import AWSS3StoragePlugin
import AWSPluginsCore

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        // Override point for customization after application launch.
        do {
            // try Amplify.add(plugin: AWSAPIPlugin(apiAuthProviderFactory: MyAPIAuthProviderFactory()))
            Amplify.Logging.logLevel = .verbose
            try Amplify.add(plugin: AWSCognitoAuthPlugin())
            try Amplify.add(plugin: AWSAPIPlugin())
            try Amplify.add(plugin: AWSS3StoragePlugin())
            try Amplify.configure()
            //            try Amplify.add(plugin: AWSCognitoAuthPlugin())
            //           // try Amplify.add(plugin: AWSAPIPlugin(modelRegistration: AmplifyModels()))
            //           // try Amplify.add(plugin: AWSS3StoragePlugin())
            //           // try Amplify.add(plugin: AWSAPIPlugin(modelRegistration: <#T##AmplifyModelRegistration?#>, sessionFactory: <#T##URLSessionBehaviorFactory?#>, apiAuthProviderFactory: <#T##APIAuthProviderFactory?#>))
            //
            ////            try Amplify.add(plugin: AWSAPIPlugin(modelRegistration: AmplifyModel()))
            //            try Amplify.configure()
        } catch {
            print("An error occurred setting up Amplify: \(error)")
        }
        IQKeyboardManager.shared.enable = true
        IQKeyboardManager.shared.toolbarConfiguration.doneBarButtonConfiguration?.title = "Done"
        
        return true
    }
    //    func configureAmplify() {
    //        do {
    //            try Amplify.add(plugin: AWSAPIPlugin(modelRegistration: AmplifyModels()))
    //            try Amplify.configure()
    //
    //            // Set the API key for your AppSync API
    //            let apiKey = "YOUR_API_KEY"
    //            try Amplify.API.configure(AWSAPIPluginConfiguration().apiKey(apiKey))
    //        } catch {
    //            print("Failed to configure Amplify with error: \(error)")
    //        }
    //    }
    //    func configureAmplify() {
    //        do {
    //            try Amplify.add(plugin: AWSAPIPlugin(modelRegistration: AWSAPIPluginConfiguration()))
    //            try Amplify.configure()
    //
    //            // Set the API key for your AppSync API directly in Amplify.API
    //            let apiKey = "YOUR_API_KEY"
    //            try Amplify.API.configure(AWSAPIPluginConfiguration().apiKey(apiKey))
    //        } catch {
    //            print("Failed to configure Amplify with error: \(error)")
    //        }
    //    }
    
    
    // MARK: UISceneSession Lifecycle
    
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
    
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }
    
    func application(_ application: UIApplication, performFetchWithCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        NotificationCenter.default.post(name: NSNotification.Name("FetchPhoneContacts"), object: nil)
        completionHandler(.newData) // Notify system that new data was fetched
    }
    
}

