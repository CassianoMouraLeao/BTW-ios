//
//  EditProfileViewController.swift
//  BTW-ios
//

import UIKit

class EditProfileViewController: UIViewController {

    // MARK: - Properties

    private let editView = EditProfileView()
    private var viewModel: EditProfileViewModel!

    // MARK: - Lifecycle

    override func loadView() {
        view = editView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Edit Profile"
        navigationItem.largeTitleDisplayMode = .never
        
        // Load existing profile data
        viewModel = EditProfileViewModel.loadFromStorage()
        
        setupView()
        bindViewModel()
        setupKeyboardDismiss()
    }

    // MARK: - Setup
    
    private func setupView() {
        // Configure view with current data
        editView.nameField.text = viewModel.name
        editView.usernameField.text = viewModel.username
        editView.bioTextView.text = viewModel.bio
        editView.initialsLabel.text = viewModel.initials
        
        // Add targets
        editView.saveButton.addTarget(self, action: #selector(saveTapped), for: .touchUpInside)
        
        // Add text field delegates to update view model
        editView.nameField.addTarget(self, action: #selector(nameFieldChanged), for: .editingChanged)
        editView.usernameField.addTarget(self, action: #selector(usernameFieldChanged), for: .editingChanged)
        editView.bioTextView.delegate = self
    }
    
    private func bindViewModel() {
        viewModel.onProfileSaved = { [weak self] in
            let saved = UIAlertController(
                title: "Saved!",
                message: "Your profile has been updated.",
                preferredStyle: .alert
            )
            saved.addAction(UIAlertAction(title: "OK", style: .default) { [weak self] _ in
                self?.navigationController?.popViewController(animated: true)
            })
            self?.present(saved, animated: true)
        }
        
        viewModel.onValidationError = { [weak self] errorMessage in
            let alert = UIAlertController(
                title: "Validation Error",
                message: errorMessage,
                preferredStyle: .alert
            )
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self?.present(alert, animated: true)
        }
    }

    // MARK: - Actions

    @objc private func saveTapped() {
        viewModel.saveProfile()
    }
    
    @objc private func nameFieldChanged() {
        viewModel.name = editView.nameField.text ?? ""
    }
    
    @objc private func usernameFieldChanged() {
        if let text = editView.usernameField.text {
            viewModel.updateUsername(text)
            // Update the field to ensure it has the @
            editView.usernameField.text = viewModel.username
        }
    }

    private func setupKeyboardDismiss() {
        let tap = UITapGestureRecognizer(target: self, action: #selector(dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }

    @objc private func dismissKeyboard() {
        view.endEditing(true)
    }
}
// MARK: - UITextViewDelegate

extension EditProfileViewController: UITextViewDelegate {
    func textViewDidChange(_ textView: UITextView) {
        viewModel.bio = textView.text
    }
}

