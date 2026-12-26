//
//  ProfileRowButton.swift
//  Marko
//
//  Created by Ivan on 16.12.2026.
//

import UIKit
import SnapKit

final class ProfileRowButton: UIControl {

    override var isHighlighted: Bool {
        
        didSet {
            
            backgroundColor = isHighlighted ? .systemGray4 : .secondarySystemGroupedBackground
        }
    }
    
    init(iconName: String? = nil, title: String, titleColour: UIColor = .label, isCentered: Bool = false) {
        super.init(frame: .zero)
        
        backgroundColor = .secondarySystemGroupedBackground
        
        setupContent(iconName: iconName, title: title, titleColour: titleColour, isCentered: isCentered)
        
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    private func setupContent(iconName: String?, title: String, titleColour: UIColor, isCentered: Bool) {
        
        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 17, weight: .regular)
        titleLabel.textColor = titleColour
        titleLabel.isUserInteractionEnabled = false
        
        if isCentered {
            titleLabel.textAlignment = .center
            addSubview(titleLabel)
            titleLabel.snp.makeConstraints { make in
                make.center.equalToSuperview()
                make.leading.trailing.equalToSuperview().inset(16)
            }
            return
        }
        
        let iconView = UIImageView()
        let iconConfig = UIImage.SymbolConfiguration(pointSize: 18, weight: .regular)
        iconView.image = iconName.flatMap { UIImage(systemName: $0, withConfiguration: iconConfig) }
        iconView.tintColor = .systemGray
        iconView.contentMode = .center
        iconView.isUserInteractionEnabled = false
        
        let chevronView = UIImageView()
        let chevronConfig = UIImage.SymbolConfiguration(pointSize: 13, weight: .semibold)
        chevronView.image = UIImage(systemName: "chevron.right", withConfiguration: chevronConfig)
        chevronView.tintColor = .tertiaryLabel
        chevronView.contentMode = .scaleAspectFit
        chevronView.isUserInteractionEnabled = false
        
        addSubviews(views: [iconView, titleLabel, chevronView])
        
        iconView.snp.makeConstraints { make in
            make.leading.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.width.equalTo(28)
            make.height.equalTo(24)
        }
        
        chevronView.snp.makeConstraints { make in
            make.trailing.equalToSuperview().inset(16)
            make.centerY.equalToSuperview()
            make.width.equalTo(10)
            make.height.equalTo(14)
        }
        
        titleLabel.snp.makeConstraints { make in
            make.leading.equalTo(iconView.snp.trailing).offset(12)
            make.trailing.lessThanOrEqualTo(chevronView.snp.leading).offset(-8)
            make.centerY.equalToSuperview()
        }
    }
}
