//
//  ProfileHeaderView.swift
//  BTW-ios
//

import UIKit

class ProfileHeaderView: UIView {

    // MARK: - Subviews

    private let coverView = UIView()
    private let gradientLayer = CAGradientLayer()

    private let avatarView: UIView = {
        let view = UIView()
        view.backgroundColor = .systemCyan
        view.layer.cornerRadius = 50
        view.layer.borderWidth = 4
        view.clipsToBounds = false
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    private let initialsLabel: UILabel = {
        let label = UILabel()
        label.text = "CL"
        label.font = .systemFont(ofSize: 36, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.text = "Cassiano Leão"
        label.font = .systemFont(ofSize: 22, weight: .bold)
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let usernameLabel: UILabel = {
        let label = UILabel()
        label.text = "@cassianoleao"
        label.font = .systemFont(ofSize: 15)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let bioLabel: UILabel = {
        let label = UILabel()
        label.text = "iOS Developer • Swift enthusiast\nBuilding great experiences 🚀"
        label.font = .systemFont(ofSize: 14)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let statsCard: UIView = {
        let view = UIView()
        view.backgroundColor = .secondarySystemBackground
        view.layer.cornerRadius = 16
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()

    let editProfileButton: UIButton = {
        var config = UIButton.Configuration.bordered()
        config.title = "Edit Profile"
        config.image = UIImage(systemName: "pencil")
        config.imagePlacement = .leading
        config.imagePadding = 6
        config.cornerStyle = .capsule
        config.baseForegroundColor = .label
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
    
    // MARK: - Configuration
    
    func configure(name: String, username: String, bio: String, initials: String, postsCount: String, followersCount: String, followingCount: String) {
        nameLabel.text = name
        usernameLabel.text = username
        bioLabel.text = bio
        initialsLabel.text = initials
        
        // Update stats - we need to recreate the stats stack with new values
        updateStats(posts: postsCount, followers: followersCount, following: followingCount)
    }
    
    private func updateStats(posts: String, followers: String, following: String) {
        // Remove existing stats stack
        statsCard.subviews.forEach { $0.removeFromSuperview() }
        
        // Create new stats stack with updated values
        let statsStack = makeStatsStack(posts: posts, followers: followers, following: following)
        statsCard.addSubview(statsStack)
        
        NSLayoutConstraint.activate([
            statsStack.topAnchor.constraint(equalTo: statsCard.topAnchor),
            statsStack.bottomAnchor.constraint(equalTo: statsCard.bottomAnchor),
            statsStack.leadingAnchor.constraint(equalTo: statsCard.leadingAnchor),
            statsStack.trailingAnchor.constraint(equalTo: statsCard.trailingAnchor)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = coverView.bounds
        avatarView.layer.borderColor = UIColor.systemGroupedBackground.cgColor
    }
    
    override var intrinsicContentSize: CGSize {
        // Provide a reasonable intrinsic size to help with auto-layout
        // This helps avoid constraint conflicts during initial setup
        let width = bounds.width > 0 ? bounds.width : UIView.noIntrinsicMetric
        return CGSize(width: width, height: UIView.noIntrinsicMetric)
    }

    // MARK: - Setup

    private func setupSubviews() {
        // Cover with gradient
        coverView.translatesAutoresizingMaskIntoConstraints = false
        gradientLayer.colors = [UIColor.systemCyan.cgColor, UIColor.systemTeal.cgColor]
        gradientLayer.startPoint = CGPoint(x: 0, y: 0)
        gradientLayer.endPoint = CGPoint(x: 1, y: 1)
        coverView.layer.addSublayer(gradientLayer)
        addSubview(coverView)

        // Avatar sits on top of cover
        avatarView.addSubview(initialsLabel)
        addSubview(avatarView)

        addSubview(nameLabel)
        addSubview(usernameLabel)
        addSubview(bioLabel)

        // Stats card
        let statsStack = makeStatsStack()
        statsCard.addSubview(statsStack)
        addSubview(statsCard)

        NSLayoutConstraint.activate([
            statsStack.topAnchor.constraint(equalTo: statsCard.topAnchor),
            statsStack.bottomAnchor.constraint(equalTo: statsCard.bottomAnchor),
            statsStack.leadingAnchor.constraint(equalTo: statsCard.leadingAnchor),
            statsStack.trailingAnchor.constraint(equalTo: statsCard.trailingAnchor)
        ])

        addSubview(editProfileButton)
    }

    private func makeStatsStack(posts: String = "42", followers: String = "1.2K", following: String = "386") -> UIStackView {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false

        let items: [(String, String)] = [(posts, "Posts"), (followers, "Followers"), (following, "Following")]
        for (index, (value, label)) in items.enumerated() {
            stack.addArrangedSubview(makeStatView(value: value, title: label))
            if index < items.count - 1 {
                stack.addArrangedSubview(makeSeparator())
            }
        }
        return stack
    }

    private func makeStatView(value: String, title: String) -> UIView {
        let container = UIView()

        let valueLabel = UILabel()
        valueLabel.text = value
        valueLabel.font = .systemFont(ofSize: 18, weight: .bold)
        valueLabel.textAlignment = .center
        valueLabel.translatesAutoresizingMaskIntoConstraints = false

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 12)
        titleLabel.textColor = .secondaryLabel
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(valueLabel)
        container.addSubview(titleLabel)

        NSLayoutConstraint.activate([
            valueLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 14),
            valueLabel.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            titleLabel.topAnchor.constraint(equalTo: valueLabel.bottomAnchor, constant: 3),
            titleLabel.centerXAnchor.constraint(equalTo: container.centerXAnchor),
            titleLabel.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -14)
        ])

        return container
    }

    private func makeSeparator() -> UIView {
        let view = UIView()
        view.backgroundColor = .separator
        view.translatesAutoresizingMaskIntoConstraints = false
        let widthConstraint = view.widthAnchor.constraint(equalToConstant: 1)
        widthConstraint.priority = .defaultHigh
        NSLayoutConstraint.activate([
            widthConstraint
        ])
        return view
    }

    private func setupConstraints() {
        // Create constraints with lower priorities for horizontal edges
        // This prevents conflicts when the view has zero width initially
        let bioLeadingConstraint = bioLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 32)
        bioLeadingConstraint.priority = .defaultHigh
        
        let bioTrailingConstraint = bioLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -32)
        bioTrailingConstraint.priority = .defaultHigh
        
        let statsCardLeadingConstraint = statsCard.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20)
        statsCardLeadingConstraint.priority = .defaultHigh
        
        let statsCardTrailingConstraint = statsCard.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20)
        statsCardTrailingConstraint.priority = .defaultHigh
        
        // Lower priority for nameLabel constraints to avoid conflicts at zero width
        // Use lower priority (.defaultLow) so they can be broken during initial layout
        let nameCenterXConstraint = nameLabel.centerXAnchor.constraint(equalTo: centerXAnchor)
        nameCenterXConstraint.priority = UILayoutPriority(rawValue: 750) // Between defaultHigh and defaultLow
        
        let nameLeadingConstraint = nameLabel.leadingAnchor.constraint(greaterThanOrEqualTo: leadingAnchor, constant: 16)
        nameLeadingConstraint.priority = UILayoutPriority(rawValue: 749)
        
        let nameTrailingConstraint = nameLabel.trailingAnchor.constraint(lessThanOrEqualTo: trailingAnchor, constant: -16)
        nameTrailingConstraint.priority = UILayoutPriority(rawValue: 749)
        
        // Lower priority for usernameLabel centerX constraint
        let usernameCenterXConstraint = usernameLabel.centerXAnchor.constraint(equalTo: centerXAnchor)
        usernameCenterXConstraint.priority = UILayoutPriority(rawValue: 750)
        
        // Edit button centerX with lower priority
        let editButtonCenterXConstraint = editProfileButton.centerXAnchor.constraint(equalTo: centerXAnchor)
        editButtonCenterXConstraint.priority = UILayoutPriority(rawValue: 750)
        
        // Avatar centerX with lower priority
        let avatarCenterXConstraint = avatarView.centerXAnchor.constraint(equalTo: centerXAnchor)
        avatarCenterXConstraint.priority = UILayoutPriority(rawValue: 750)
        
        NSLayoutConstraint.activate([
            coverView.topAnchor.constraint(equalTo: topAnchor),
            coverView.leadingAnchor.constraint(equalTo: leadingAnchor),
            coverView.trailingAnchor.constraint(equalTo: trailingAnchor),
            coverView.heightAnchor.constraint(equalToConstant: 110),

            avatarCenterXConstraint,
            avatarView.topAnchor.constraint(equalTo: coverView.bottomAnchor, constant: -50),
            avatarView.widthAnchor.constraint(equalToConstant: 100),
            avatarView.heightAnchor.constraint(equalToConstant: 100),

            initialsLabel.centerXAnchor.constraint(equalTo: avatarView.centerXAnchor),
            initialsLabel.centerYAnchor.constraint(equalTo: avatarView.centerYAnchor),

            nameLabel.topAnchor.constraint(equalTo: avatarView.bottomAnchor, constant: 12),
            nameCenterXConstraint,
            nameLeadingConstraint,
            nameTrailingConstraint,

            usernameLabel.topAnchor.constraint(equalTo: nameLabel.bottomAnchor, constant: 4),
            usernameCenterXConstraint,

            bioLabel.topAnchor.constraint(equalTo: usernameLabel.bottomAnchor, constant: 8),
            bioLeadingConstraint,
            bioTrailingConstraint,

            statsCard.topAnchor.constraint(equalTo: bioLabel.bottomAnchor, constant: 20),
            statsCardLeadingConstraint,
            statsCardTrailingConstraint,

            editProfileButton.topAnchor.constraint(equalTo: statsCard.bottomAnchor, constant: 16),
            editButtonCenterXConstraint,
            editProfileButton.widthAnchor.constraint(equalToConstant: 190),
            editProfileButton.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -20)
        ])
    }
}
