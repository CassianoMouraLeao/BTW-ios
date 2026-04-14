//
//  EditProfileView.swift
//  BTW-ios
//

import UIKit

class EditProfileView: UIView {

    // MARK: - Subviews

    let scrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.alwaysBounceVertical = true
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private let contentView: UIView = {
        let view = UIView()
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // Avatar
    let avatarView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemCyan
        view.layer.cornerRadius = 50
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    let initialsLabel: UILabel = {
        let label = UILabel()
        label.text = "CL"
        label.font = .systemFont(ofSize: 36, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    let changePhotoButton: UIButton = {
        var config = UIButton.Configuration.plain()
        config.title = "Change Photo"
        config.baseForegroundColor = .systemCyan
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { container in
            var updated = container
            updated.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
            return updated
        }
        return UIButton(configuration: config)
    }()

    // Form fields
    let nameField = EditProfileView.makeTextField(placeholder: "Full name")
    let usernameField = EditProfileView.makeTextField(placeholder: "@username")

    let bioTextView: UITextView = {
        let tv = UITextView()
        tv.font = .systemFont(ofSize: 16)
        tv.textColor = .label
        tv.text = "iOS Developer • Swift enthusiast\nBuilding great experiences 🚀"
        tv.backgroundColor = .secondarySystemGroupedBackground
        tv.layer.cornerRadius = 12
        tv.textContainerInset = UIEdgeInsets(top: 12, left: 10, bottom: 12, right: 10)
        tv.isScrollEnabled = false
        tv.translatesAutoresizingMaskIntoConstraints = false
        return tv
    }()

    let saveButton: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = "Save Changes"
        config.cornerStyle = .large
        config.baseBackgroundColor = .systemCyan
        config.baseForegroundColor = .white
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { container in
            var updated = container
            updated.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
            return updated
        }
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    // MARK: - Init

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .systemGroupedBackground
        setupSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Setup

    private func setupSubviews() {
        addSubview(scrollView)
        scrollView.addSubview(contentView)

        avatarView.addSubview(initialsLabel)

        changePhotoButton.translatesAutoresizingMaskIntoConstraints = false

        let nameSection = makeFormSection(title: "NAME", field: nameField)
        let usernameSection = makeFormSection(title: "USERNAME", field: usernameField)
        let bioSection = makeBioSection()

        [avatarView, changePhotoButton, nameSection, usernameSection, bioSection, saveButton].forEach {
            contentView.addSubview($0)
        }
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),

            avatarView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 28),
            avatarView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            avatarView.widthAnchor.constraint(equalToConstant: 100),
            avatarView.heightAnchor.constraint(equalToConstant: 100),

            initialsLabel.centerXAnchor.constraint(equalTo: avatarView.centerXAnchor),
            initialsLabel.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),

            changePhotoButton.topAnchor.constraint(equalTo: avatarView.bottomAnchor, constant: 8),
            changePhotoButton.centerXAnchor.constraint(equalTo: contentView.centerXAnchor)
        ])

        // Form sections
        let formSections = contentView.subviews.filter { $0.tag == 100 }
        var previousAnchor = changePhotoButton.bottomAnchor

        for section in formSections {
            NSLayoutConstraint.activate([
                section.topAnchor.constraint(equalTo: previousAnchor, constant: 24),
                section.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
                section.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
            ])
            previousAnchor = section.bottomAnchor
        }

        NSLayoutConstraint.activate([
            saveButton.topAnchor.constraint(equalTo: previousAnchor, constant: 32),
            saveButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            saveButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            saveButton.heightAnchor.constraint(equalToConstant: 54),
            saveButton.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -32)
        ])
    }

    // MARK: - Helpers

    private func makeFormSection(title: String, field: UITextField) -> UIView {
        let container = UIView()
        container.tag = 100
        container.translatesAutoresizingMaskIntoConstraints = false

        let label = UILabel()
        label.text = title
        label.font = .systemFont(ofSize: 12, weight: .semibold)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(label)
        container.addSubview(field)

        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: container.topAnchor),
            label.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 4),

            field.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 6),
            field.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            field.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            field.heightAnchor.constraint(equalToConstant: 50),
            field.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])

        return container
    }

    private func makeBioSection() -> UIView {
        let container = UIView()
        container.tag = 100
        container.translatesAutoresizingMaskIntoConstraints = false

        let label = UILabel()
        label.text = "BIO"
        label.font = .systemFont(ofSize: 12, weight: .semibold)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(label)
        container.addSubview(bioTextView)

        NSLayoutConstraint.activate([
            label.topAnchor.constraint(equalTo: container.topAnchor),
            label.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 4),

            bioTextView.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 6),
            bioTextView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            bioTextView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            bioTextView.heightAnchor.constraint(greaterThanOrEqualToConstant: 90),
            bioTextView.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])

        return container
    }

    private static func makeTextField(placeholder: String) -> UITextField {
        let tf = UITextField()
        tf.placeholder = placeholder
        tf.font = .systemFont(ofSize: 16)
        tf.backgroundColor = .secondarySystemGroupedBackground
        tf.layer.cornerRadius = 12
        tf.leftView = UIView(frame: CGRect(x: 0, y: 0, width: 14, height: 0))
        tf.leftViewMode = .always
        tf.clearButtonMode = .whileEditing
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }
}
