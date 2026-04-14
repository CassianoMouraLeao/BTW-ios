//
//  AppCardCell.swift
//  BTW-ios
//

import UIKit

class AppCardCell: UITableViewCell {

    static let reuseIdentifier = "AppCardCell"

    // MARK: - Callbacks

    var onAppStoreTapped: (() -> Void)?

    // MARK: - Subviews

    private let cardView: UIView = {
        let view = UIView()
        view.backgroundColor = .secondarySystemGroupedBackground
        view.layer.cornerRadius = 20
        view.layer.shadowColor = UIColor.black.cgColor
        view.layer.shadowOpacity = 0.08
        view.layer.shadowOffset = CGSize(width: 0, height: 4)
        view.layer.shadowRadius = 12
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    // Colored background + SF symbol — shown while the real icon loads
    private let iconContainerView: UIView = {
        let view = UIView()
        view.layer.cornerRadius = 16
        view.clipsToBounds = true
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let placeholderIconView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.tintColor = .white
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    // Real app icon — hidden until fetched, then fades in
    private let appIconImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.alpha = 0
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 18, weight: .bold)
        label.numberOfLines = 1
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let categoryBadge: PaddedLabel = {
        let label = PaddedLabel(padding: UIEdgeInsets(top: 2, left: 8, bottom: 2, right: 8))
        label.font = .systemFont(ofSize: 11, weight: .semibold)
        label.textAlignment = .center
        label.layer.cornerRadius = 8
        label.clipsToBounds = true
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let roleLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.textColor = .secondaryLabel
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.numberOfLines = 2
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let divider: UIView = {
        let view = UIView()
        view.backgroundColor = .separator
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let appStoreButton: UIButton = {
        var config = UIButton.Configuration.plain()
        config.title = "View on App Store"
        config.image = UIImage(systemName: "arrow.up.right.square.fill")
        config.imagePlacement = .trailing
        config.imagePadding = 6
        config.titleTextAttributesTransformer = UIConfigurationTextAttributesTransformer { container in
            var updated = container
            updated.font = UIFont.systemFont(ofSize: 15, weight: .semibold)
            return updated
        }
        let button = UIButton(configuration: config)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    // MARK: - Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        backgroundColor = .clear
        selectionStyle = .none
        setupSubviews()
        setupConstraints()
        appStoreButton.addTarget(self, action: #selector(appStoreTapped), for: .touchUpInside)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        appIconImageView.image = nil
        appIconImageView.alpha = 0
        placeholderIconView.alpha = 1
        iconContainerView.backgroundColor = nil
        onAppStoreTapped = nil
    }

    // MARK: - Configure

    func configure(with app: PortfolioApp) {
        nameLabel.text = app.name
        roleLabel.text = app.role.uppercased()
        // Use fetched description from App Store if available, otherwise use the default
        descriptionLabel.text = app.fetchedDescription ?? app.description
        placeholderIconView.image = UIImage(systemName: app.iconName)
        iconContainerView.backgroundColor = app.accentColor

        categoryBadge.text = app.category
        categoryBadge.backgroundColor = app.accentColor.withAlphaComponent(0.15)
        categoryBadge.textColor = app.accentColor

        appStoreButton.tintColor = app.accentColor
    }

    /// Called once the real app icon has been fetched. Fades in over the placeholder.
    func setAppIcon(_ image: UIImage, animated: Bool = true) {
        appIconImageView.image = image
        let duration = animated ? 0.35 : 0
        UIView.animate(withDuration: duration) {
            self.appIconImageView.alpha = 1
            self.placeholderIconView.alpha = 0
        }
    }

    // MARK: - Actions

    @objc private func appStoreTapped() {
        onAppStoreTapped?()
    }

    // MARK: - Setup

    private func setupSubviews() {
        contentView.addSubview(cardView)

        iconContainerView.addSubview(placeholderIconView)
        iconContainerView.addSubview(appIconImageView)

        [iconContainerView, nameLabel, categoryBadge, roleLabel,
         descriptionLabel, divider, appStoreButton].forEach {
            cardView.addSubview($0)
        }
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            // Card
            cardView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            cardView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 16),
            cardView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16),
            cardView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),

            // Icon container
            iconContainerView.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            iconContainerView.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            iconContainerView.widthAnchor.constraint(equalToConstant: 62),
            iconContainerView.heightAnchor.constraint(equalToConstant: 62),

            // Placeholder SF symbol (centered, 30x30)
            placeholderIconView.centerXAnchor.constraint(equalTo: iconContainerView.centerXAnchor),
            placeholderIconView.centerYAnchor.constraint(equalTo: iconContainerView.centerYAnchor),
            placeholderIconView.widthAnchor.constraint(equalToConstant: 30),
            placeholderIconView.heightAnchor.constraint(equalToConstant: 30),

            // Real app icon (fills the container)
            appIconImageView.topAnchor.constraint(equalTo: iconContainerView.topAnchor),
            appIconImageView.leadingAnchor.constraint(equalTo: iconContainerView.leadingAnchor),
            appIconImageView.trailingAnchor.constraint(equalTo: iconContainerView.trailingAnchor),
            appIconImageView.bottomAnchor.constraint(equalTo: iconContainerView.bottomAnchor),

            // Name
            nameLabel.topAnchor.constraint(equalTo: cardView.topAnchor, constant: 20),
            nameLabel.leadingAnchor.constraint(equalTo: iconContainerView.trailingAnchor, constant: 14),
            nameLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),

            // Category badge
            categoryBadge.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 5),
            categoryBadge.leadingAnchor.constraint(equalTo: iconContainerView.trailingAnchor, constant: 14),
            categoryBadge.heightAnchor.constraint(equalToConstant: 20),

            // Role
            roleLabel.topAnchor.constraint(equalTo: categoryBadge.bottomAnchor, constant: 4),
            roleLabel.leadingAnchor.constraint(equalTo: iconContainerView.trailingAnchor, constant: 14),
            roleLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -16),

            // Description
            descriptionLabel.topAnchor.constraint(equalTo: iconContainerView.bottomAnchor, constant: 14),
            descriptionLabel.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            descriptionLabel.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),

            // Divider
            divider.topAnchor.constraint(equalTo: descriptionLabel.bottomAnchor, constant: 14),
            divider.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 20),
            divider.trailingAnchor.constraint(equalTo: cardView.trailingAnchor, constant: -20),
            divider.heightAnchor.constraint(equalToConstant: 0.5),

            // App Store button
            appStoreButton.topAnchor.constraint(equalTo: divider.bottomAnchor, constant: 2),
            appStoreButton.leadingAnchor.constraint(equalTo: cardView.leadingAnchor, constant: 12),
            appStoreButton.bottomAnchor.constraint(equalTo: cardView.bottomAnchor, constant: -4),
            appStoreButton.heightAnchor.constraint(equalToConstant: 44)
        ])
    }
}
// MARK: - PaddedLabel

/// A UILabel subclass that adds padding around the text for better badge appearance
private class PaddedLabel: UILabel {
    var padding: UIEdgeInsets
    
    init(padding: UIEdgeInsets) {
        self.padding = padding
        super.init(frame: .zero)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func drawText(in rect: CGRect) {
        super.drawText(in: rect.inset(by: padding))
    }
    
    override var intrinsicContentSize: CGSize {
        let size = super.intrinsicContentSize
        return CGSize(
            width: size.width + padding.left + padding.right,
            height: size.height + padding.top + padding.bottom
        )
    }
}

