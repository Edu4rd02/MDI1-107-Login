//
//  MDI1_107_LoginUITestsLaunchTests.swift
//  MDI1-107-Login
//
//  Created by Jose Eduardo Becerra Flores on 22/12/26.
//

import XCTest

@testable import MDI1_107_Login

final class MDI1_107_Login_UITestsLaunchTests: XCTestCase {
    
    // SUT
    // App
    var app: XCUIApplication!
    
    override func tearDownWithError() throws {
        app = nil
    }
    
    override func setUpWithError() throws {
        app = XCUIApplication()
        
        app.launch()
    }
    
    func test_01_elementExist() throws {
        // Check if there is a textField with the id emailTextField
        XCTAssertTrue(app.textFields["emailTextField"].exists, "User email cant be found or visible")
        
        // Challenge #1
        // Make sure we have the password field and login button
        
        XCTAssertTrue(app.secureTextFields["passwordTextField"].exists, "Password field cant be found or visible")
        
        XCTAssertTrue(app.buttons["loginButton"].exists, "Login button cant be found or visible")
    }
    
    func test_02_canTypeIntoFields() throws {
        let emailTextField = app.textFields["emailTextField"]
        let passwordField = app.secureTextFields["passwordTextField"]
        
        emailTextField.tap()
        emailTextField.typeText("admin")
        
        passwordField.tap()
        passwordField.typeText("secret123")
        
        XCTAssertEqual(emailTextField.value as? String, "admin")
    }
    
    func test_03_loginButtonDisableWhenEmptyField() throws {
        let button = app.buttons["loginButton"]
        
        typeCredentials(email: "", password: "")
        
        XCTAssertFalse(button.isEnabled)
    }
    
    func test_04_messageErrorDisplayedWithWrongCredentials() throws {
        let message = app.staticTexts["messageText"]

        tryToLoginWithCredentials(email: "abc", password: "1234")
                
        XCTAssertTrue(message.exists)
        XCTAssertEqual(message.label, "Wrong or empty password/email" )
    }
    
    func test_05_greetingMessageDisplayedWithCorrectCredentials() throws {
        let message = app.staticTexts["messageText"]
        
        tryToLoginWithCredentials(email: "admin", password: "secret123")
                
        XCTAssertTrue(message.exists)
        XCTAssertEqual(message.label, "Hello admin" )
    }
    
    func test_06_goToHomeViewButtonVisibleWithCorrectCredentials() throws {
        let navLink = app.buttons["goToHomeViewButton"]
        
        tryToLoginWithCredentials(email: "admin", password: "secret123")
                
        XCTAssertTrue(navLink.waitForExistence(timeout: 2))
    }
    
    func test_07_goToHomeViewButtonNotVisibleWithIncorrectCredentials() throws {
        let navLink = app.buttons["goToHomeViewButton"]
        
        tryToLoginWithCredentials(email: "abcd", password: "1234")
        
        XCTAssertFalse(navLink.waitForExistence(timeout: 2))
    }
    
    func test_08_navigateToHomeView() throws {
        let navLink = app.buttons["goToHomeViewButton"]
        
        tryToLoginWithCredentials(email: "admin", password: "secret123")
        
        navLink.tap()
        
        XCTAssertEqual(app.staticTexts.firstMatch.label, "Hello, world!")
    }
    
    // Helper functions
    
    func tryToLoginWithCredentials(email: String, password: String){
        let button = app.buttons["loginButton"]
        typeCredentials(email: email, password: password)
        button.tap()
    }
    
    func typeCredentials(email: String, password: String) {
        let emailTextField = app.textFields["emailTextField"]
        let passwordField = app.secureTextFields["passwordTextField"]
        
        emailTextField.tap()
        emailTextField.typeText(email)
        
        passwordField.tap()
        passwordField.typeText(password)
    }
}
