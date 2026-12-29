//
//  ProfileVC.swift
//  Marko
//
//  Created by Ivan on 25.03.2026.
//

import UIKit
import SnapKit

class ProfileVC: UIViewController {
    
    // MARK: - Properties
    
    var vm: ProfileVM
    
    // MARK: - UI
    
    private let scrollView: UIScrollView = {
        let scroll = UIScrollView()
        scroll.alwaysBounceVertical = true
        return scroll
    }()
    
    private let contentStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 24
        return stack
    }()
    
    private lazy var identityCard: UIView = makeCard()
    
    private let monogramLabel: UILabel = {
        let label = UILabel()
        label.backgroundColor = .systemGray
        label.textColor = .white
        label.font = .systemFont(ofSize: 20, weight: .semibold)
        label.textAlignment = .center
        label.layer.cornerRadius = 22
        label.clipsToBounds = true
        return label
    }()
    
    private let emailLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 17, weight: .regular)
        label.textColor = .label
        label.numberOfLines = 1
        label.lineBreakMode = .byTruncatingTail
        return label
    }()
    
    // MARK: - Legal Card
    
    private lazy var legalCard: UIView = makeCard()
    
    private lazy var termsRow: ProfileRowButton = {
        let row = ProfileRowButton(iconName: "doc.text", title: "Terms of Service")
        row.addAction(UIAction(handler: { [weak self] _ in
            self?.present(TermsOfServiceVC(), animated: true)
        }), for: .touchUpInside)
        return row
    }()
    
    private let legalSeparator: UIView = {
        let view = UIView()
        view.backgroundColor = .separator
        return view
    }()
    
    private lazy var privacyRow: ProfileRowButton = {
        let privacyRow = ProfileRowButton(iconName: "hand.raised", title: "Privacy Policy")
        privacyRow.addAction(UIAction(handler: { [weak self] _ in
            self?.present(PrivacyPolicyVC(), animated: true)
        }), for: .touchUpInside)
        return privacyRow
    }()
    
    // Sign out
    
    private lazy var signOutCard: UIView = makeCard()
    
    private lazy var signOutRow: ProfileRowButton = {
        let row = ProfileRowButton(title: "Sign Out", titleColour: UIColor.systemRed, isCentered: true)
        
        row.addAction(UIAction(handler: { [weak self] _ in
            self?.vm.signOut()
        }), for: .touchUpInside)
        
        return row
    }()
    
    // Footer
    
    private let footerView = UIView()
    
    private lazy var deleteButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Delete Account", for: .normal)
        button.setTitleColor(.secondaryLabel, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 15, weight: .regular)
        button.contentEdgeInsets = UIEdgeInsets(top: 0, left: 24, bottom: 0, right: 24)
        button.addAction(UIAction(handler: { [weak self] _ in
            self?.vm.deleteAccount()
        }), for: .touchUpInside)
        return button
    }()
    
    
    // MARK: - Init
    
    init(vm: ProfileVM) {
        self.vm = vm
        super.init(nibName: nil, bundle: nil)
        
        title = "Profile"
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        configureUserData()

    }

    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        
        if isMovingFromParent {
            
            vm.didClose?()
            
        }
    }
    
    deinit {
        print("♻️ ProfileVC deinit")
    }
    
    // MARK: - Setup
    
    private func setupUI() {
        
        view.backgroundColor = .systemGroupedBackground
        
        view.addSubviews(views: [
        
            scrollView,
            footerView
        
        ])
        
        scrollView.addSubview(contentStack)
        
        setupIdentityCard()
        setupLegalCard()
        setupSignOutCard()
        setupFooter()
        
        contentStack.addArrangedSubviews(view: [
        
            identityCard,
            legalCard,
            signOutCard
        ])
        
        footerView.snp.makeConstraints { maker in
            maker.leading.trailing.equalToSuperview()
            maker.bottom.equalTo(view.safeAreaLayoutGuide)
        }
        
        scrollView.snp.makeConstraints { maker in
            
            maker.top.leading.trailing.equalTo(view.safeAreaLayoutGuide)
            maker.bottom.equalTo(footerView.snp.top)
        }
        
        contentStack.snp.makeConstraints { maker in
            
            maker.top.equalTo(scrollView.contentLayoutGuide).offset(24)
            maker.leading.trailing.equalTo(scrollView.contentLayoutGuide).inset(16)
            maker.bottom.equalTo(scrollView.contentLayoutGuide).inset(16)
            maker.width.equalTo(scrollView.frameLayoutGuide).offset(-32)
            
        }
        
    }
    
    private func setupIdentityCard() {
        
        identityCard.addSubviews(views: [
        
            monogramLabel,
            emailLabel
        
        ])
        
        identityCard.snp.makeConstraints { maker in
            
            maker.height.equalTo(72)
            
        }
        
        monogramLabel.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.size.equalTo(44)
        }
        
        emailLabel.snp.makeConstraints { make in
            make.leading.equalTo(monogramLabel.snp.trailing).offset(12)
            make.trailing.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
        }
        
    }
    
    private func setupLegalCard() {
        
        legalCard.addSubviews(views: [
            termsRow,
            legalSeparator,
            privacyRow
        
        ])
        
        termsRow.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(44)
        }
        
        legalSeparator.snp.makeConstraints { make in
            make.top.equalTo(termsRow.snp.bottom)
            make.leading.equalToSuperview().inset(56)
            make.trailing.equalToSuperview()
            make.height.equalTo(0.5)
        }
        
        privacyRow.snp.makeConstraints { make in
            make.top.equalTo(legalSeparator.snp.bottom)
            make.leading.trailing.bottom.equalToSuperview()
            make.height.equalTo(44)
        }
    }
    
    private func setupSignOutCard() {
        
        signOutCard.addSubview(signOutRow)
        
        signOutRow.snp.makeConstraints { maker in
            
            maker.edges.equalToSuperview()
            maker.height.equalTo(44)
            
        }
    }
    
    private func setupFooter() {
        
        footerView.addSubview(deleteButton)
        
        deleteButton.snp.makeConstraints { maker in
            
            maker.top.equalToSuperview()
            maker.bottom.equalToSuperview().inset(8)
            maker.centerX.equalToSuperview()
            maker.height.equalTo(44)
            
        }
    }
    
    private func configureUserData() {
        
        monogramLabel.text = vm.userInitials
        emailLabel.text = vm.userEmail
        
    }

    
    private func makeCard() -> UIView {
        
        let view = UIView()
        view.backgroundColor = .secondarySystemGroupedBackground
        view.layer.cornerRadius = 10
        view.layer.cornerCurve = .continuous
        view.clipsToBounds = true
        return view
    }
    
}
