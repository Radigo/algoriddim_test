//
//  SelectBtn.swift
//  algoridim_test
//
//  Created by Julien Levaisque on 18/02/2026.
//

import UIKit

class SelectBtn: UIView {

    var padding :CGFloat = 50
    
    private lazy var selectBtn: UIButton = {
        var config = UIButton.Configuration.filled()
        config.baseBackgroundColor = UIColor(white: 1, alpha: 0.1)
        config.buttonSize = .large
        config.cornerStyle = .large
        
        let btn = UIButton(configuration: config)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(onTapSelect), for: .touchUpInside)
        
        btn.layer.sublayers?[0].borderColor = CGColor(red: 51/255, green: 153/255, blue: 255/255, alpha: 0)
        btn.layer.sublayers?[0].borderWidth = 2
        btn.layer.sublayers?[0].cornerRadius = 12
        return btn
    }()
    
    private lazy var checkOff: UIImageView = {
        var checkOffImg = UIImage(named: "check_off")
        let checkOffVw = UIImageView(image: checkOffImg)
        checkOffVw.translatesAutoresizingMaskIntoConstraints = false
        return checkOffVw
    }()
    

    private lazy var checkOn: UIImageView = {
        var checkOnImg = UIImage(named: "check_on")
        let checkOnVw = UIImageView(image: checkOnImg)
        checkOnVw.translatesAutoresizingMaskIntoConstraints = false
        return checkOnVw
    }()
    
    private lazy var selectorLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.font = .systemFont(ofSize: 16, weight: .light)
        label.textColor = .white
        return label
    }()
    
    private var action: () -> ()
    
    init(action: @escaping () -> (), strContent: String) {
        self.action = action
        super.init(frame: .zero)
        setup(strContent: strContent)
        setUnselected()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init coder has not been implemented")
    }
    
    func setSelected() {
        checkOn.isHidden = false
        checkOff.isHidden = true
        
        selectBtn.layer.sublayers?[0].borderColor = CGColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 1)
        
        UIView.animate(withDuration: 0.3, delay: 0, options: .curveEaseOut, animations: {
            self.selectBtn.layer.sublayers?[0].borderColor = CGColor(red: 51/255, green: 153/255, blue: 255/255, alpha: 1)
        })
    }
    
    func setUnselected() {
        checkOn.isHidden = true
        checkOff.isHidden = false
        
        selectBtn.layer.sublayers?[0].borderColor = CGColor(red: 51/255, green: 153/255, blue: 255/255, alpha: 0)
    }
}

private extension SelectBtn {
    func setup(strContent: String) {
        self.translatesAutoresizingMaskIntoConstraints = false
        
        selectorLabel.text = strContent
        
        self.addSubview(selectBtn)
        self.addSubview(checkOff)
        self.addSubview(checkOn)
        self.addSubview(selectorLabel)
        
        NSLayoutConstraint.activate([
            self.heightAnchor.constraint(equalToConstant: 48),
            
            selectBtn.topAnchor.constraint(equalTo: self.topAnchor),
            selectBtn.bottomAnchor.constraint(equalTo: self.bottomAnchor),
            selectBtn.leadingAnchor.constraint(equalTo: self.leadingAnchor),
            selectBtn.trailingAnchor.constraint(equalTo: self.trailingAnchor),
            
            checkOff.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            checkOff.centerXAnchor.constraint(equalTo: self.leadingAnchor, constant: padding / 2),
            
            checkOn.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            checkOn.centerXAnchor.constraint(equalTo: self.leadingAnchor, constant: padding / 2),
            
            selectorLabel.centerYAnchor.constraint(equalTo: self.centerYAnchor),
            selectorLabel.leadingAnchor.constraint(equalTo: self.leadingAnchor, constant: padding)
        ])
    }
    
    @objc func onTapSelect(sender: UIButton) {
        action()
        setSelected()
    }
}
