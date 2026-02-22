//
//  YourInitialViewController.swift
//  algoridim_test
//
//  Created by Julien Levaisque on 18/02/2026.
//


import UIKit

class ATestViewController: UIViewController {
    var pageIndex:Int = 0
    var numPages = 4
    var userChoice = -1
    
    var welcomeStr = "Welcome to djay!"
    var mixStr = "Mix Your Favorite Music"
    var selectTitleStr = "Welcome DJ"
    var selectSubTitleStr = "What's your DJ skill level?"
    var selectChoicesStr = ["I'm new to DJing", "I've used DJ apps before", "I'm a professional DJ"]
    var constinueStr = "Continue"
    var letsGoStr = "Let's go"
    var doneStr = "Done"
    var doneMessageStr = ["Welcome to the club. You made it!", "Welcome to the heartbeat of the night!", "We've been expecting you!"]
    
    var isDeviceLandscape = false
    
    var padding :CGFloat = 20
    var bottomContainerHeightPortrait :CGFloat = 116
    var bottomContainerHeightLandscape :CGFloat = 116
    var columnCenter :CGFloat = 150
    // The common layouts
    var portraitLayoutSetup = [NSLayoutConstraint]()
    var landscapeLayoutSetup = [NSLayoutConstraint]()
    // Each page layouts (refreshed when changing page)
    var portraitLayout = [NSLayoutConstraint]()
    var landscapeLayout = [NSLayoutConstraint]()
                           
    private lazy var bg: UIView = {
        var bg = GradientBG()
        bg.translatesAutoresizingMaskIntoConstraints = false
        return bg
    }()
    
    private lazy var bottomContainer: UIView = {
        var container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        return container
    }()
    
    private lazy var mainContainer: UIView = {
        var container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false
        return container
    }()
    
    private lazy var logo: UIImageView = {
        var image = UIImage(named: "djay_logo")
        var imageView = UIImageView(image: image)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private lazy var hero: UIImageView = {
        var image = UIImage(named: "hero")
        var imageView = UIImageView(image: image)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private lazy var ada: UIImageView = {
        var image = UIImage(named: "ada")
        var imageView = UIImageView(image: image)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private lazy var icon: UIImageView = {
        var image = UIImage(named: "icon")
        var imageView = UIImageView(image: image)
        imageView.translatesAutoresizingMaskIntoConstraints = false
        imageView.contentMode = .scaleAspectFit
        return imageView
    }()
    
    private lazy var continueBtn: UIButton = {
        var config = UIButton.Configuration.filled()
        config.title = constinueStr
        config.baseBackgroundColor = UIColor(red: 51/255, green: 153/255, blue: 255/255, alpha: 1)
        config.baseForegroundColor = .white
        config.buttonSize = .large
        config.cornerStyle = .large
        
        let btn = UIButton(configuration: config)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(onTapContinue), for: .touchUpInside)
        
        return btn
    }()
    
    private lazy var debugRestartBtn: UIButton = {
        var config = UIButton.Configuration.borderless()
        config.title = "restart"
        config.baseForegroundColor = .white
        config.buttonSize = .small
        
        let btn = UIButton(configuration: config)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.addTarget(self, action: #selector(onTapRestart), for: .touchUpInside)
        
        return btn
    }()
    
    private lazy var welcomeLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = welcomeStr
        label.textColor = .white
        label.font = .systemFont(ofSize: 20, weight: .medium)
        return label
    }()
    
    private lazy var mixLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = mixStr
        label.textColor = .white
        label.font = .systemFont(ofSize: 34, weight: .bold)
        label.numberOfLines = 2
        label.textAlignment = .center
        
        return label
    }()
    
    
    private lazy var promptTitleLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = selectTitleStr
        label.textColor = .white
        label.font = .systemFont(ofSize: 34, weight: .bold)
        return label
    }()
    
    
    private lazy var promptLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = selectSubTitleStr
        label.textColor = .white
        label.alpha = 0.6
        label.font = .systemFont(ofSize: 20, weight: .medium)
        return label
    }()
    
    private lazy var selectorList: UIStackView = {
        let sv = UIStackView()
        sv.translatesAutoresizingMaskIntoConstraints = false
        sv.axis = .vertical
        sv.spacing = 8
        return sv
    }()
    
    private lazy var pageList: UIPageControl = {
        var control = UIPageControl()
        control.translatesAutoresizingMaskIntoConstraints = false
        control.numberOfPages = numPages
        return control
    }()
    
    private lazy var finalMessage: UILabel = {
        var label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textColor = .white
        label.font = .systemFont(ofSize: 34, weight: .bold)
        label.numberOfLines = 3
        label.textAlignment = .center
        return label
    }()
    
    func isLandscape()->Bool {
        if (UIDevice.current.orientation == .unknown) {
            let startupOrientation = (UIApplication.shared.connectedScenes.first as? UIWindowScene)?.windows.first?.windowScene?.interfaceOrientation
            if (startupOrientation == .landscapeLeft || startupOrientation == .landscapeRight) {
                return true
            }
        }
        
        return UIDevice.current.orientation.isLandscape
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setup()
        displayPage(pageIndex: self.pageIndex)
    }
    
    override func viewWillTransition(to size: CGSize, with coordinator: any UIViewControllerTransitionCoordinator) {
        isDeviceLandscape = isLandscape()
        onLayoutUpdate(isLandscape: isDeviceLandscape)
    }
}

private extension ATestViewController {
    func setup() {
        isDeviceLandscape = isLandscape()
        
        // Commons
        view.addSubview(bg)
        view.addSubview(bottomContainer)
        view.addSubview(mainContainer)
        bottomContainer.addSubview(pageList)
        bottomContainer.addSubview(continueBtn)
        
        NSLayoutConstraint.activate([
            // BG
            bg.topAnchor.constraint(equalTo: view.topAnchor),
            bg.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            bg.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bg.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            // Bottom Container
            bottomContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            bottomContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            // Main Container
            mainContainer.topAnchor.constraint(equalTo: view.topAnchor),
            mainContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            mainContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            // Continue btn
            continueBtn.topAnchor.constraint(equalTo: bottomContainer.topAnchor, constant: 10),
            continueBtn.heightAnchor.constraint(equalToConstant: 44),
            
            // Page Control
            pageList.centerXAnchor.constraint(equalTo: bottomContainer.centerXAnchor),
            pageList.centerYAnchor.constraint(equalTo: bottomContainer.bottomAnchor, constant: -padding)
        ]);
        
        portraitLayoutSetup.append(continueBtn.leadingAnchor.constraint(equalTo: bottomContainer.leadingAnchor, constant: padding))
        portraitLayoutSetup.append(continueBtn.trailingAnchor.constraint(equalTo: bottomContainer.trailingAnchor, constant: -padding))
        portraitLayoutSetup.append(bottomContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -bottomContainerHeightPortrait))
        portraitLayoutSetup.append(mainContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -bottomContainerHeightPortrait))
        
        landscapeLayoutSetup.append(continueBtn.leadingAnchor.constraint(equalTo: bottomContainer.leadingAnchor, constant: 200))
        landscapeLayoutSetup.append(continueBtn.trailingAnchor.constraint(equalTo: bottomContainer.trailingAnchor, constant: -200))
        landscapeLayoutSetup.append(bottomContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -bottomContainerHeightLandscape))
        landscapeLayoutSetup.append(mainContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -bottomContainerHeightLandscape))
    }
    
    func displayPage(pageIndex: Int) {
        self.pageIndex = pageIndex
        
        // Update dots
        pageList.currentPage = self.pageIndex
        
        // Prepare next page set of constraints
        portraitLayout.removeAll()
        landscapeLayout.removeAll()
        
        switch (pageIndex) {
        case 0:
            // Welcome
            mainContainer.addSubview(logo)
            mainContainer.addSubview(welcomeLabel)
            
            
            NSLayoutConstraint.activate([
                // Logo
                logo.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor),
                logo.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor),
                logo.widthAnchor.constraint(equalToConstant: 212),
                
                // Welcome label
                welcomeLabel.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor),
                welcomeLabel.bottomAnchor.constraint(equalTo: mainContainer.bottomAnchor, constant: -padding),
            ])
            
        case 1:
            // Transition from Welcome
            logo.removeFromSuperview()
            welcomeLabel.removeFromSuperview()
            
            // Mix
            view.addSubview(logo)
            view.addSubview(hero)
            view.addSubview(mixLabel)
            view.addSubview(ada)
            
            NSLayoutConstraint.activate([
                // Logo
                logo.widthAnchor.constraint(equalToConstant: 212),
                
                // Hero
                hero.widthAnchor.constraint(equalToConstant: 310),
                
                // Ada
                ada.widthAnchor.constraint(equalToConstant: 202),
            ])
            
            portraitLayout.append(logo.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(logo.bottomAnchor.constraint(equalTo: hero.topAnchor, constant: -padding))
            portraitLayout.append(hero.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(hero.bottomAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            portraitLayout.append(mixLabel.topAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            portraitLayout.append(mixLabel.leadingAnchor.constraint(equalTo: mainContainer.leadingAnchor, constant: padding))
            portraitLayout.append(mixLabel.trailingAnchor.constraint(equalTo: mainContainer.trailingAnchor, constant: -padding))
            portraitLayout.append(ada.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(ada.topAnchor.constraint(equalTo: mixLabel.bottomAnchor, constant: padding))
            
            landscapeLayout.append(logo.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: -columnCenter))
            landscapeLayout.append(logo.bottomAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            landscapeLayout.append(hero.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: columnCenter))
            landscapeLayout.append(hero.bottomAnchor.constraint(equalTo: mainContainer.centerYAnchor, constant: 60))
            landscapeLayout.append(mixLabel.topAnchor.constraint(equalTo: hero.bottomAnchor, constant: -20))
            landscapeLayout.append(mixLabel.leadingAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            landscapeLayout.append(mixLabel.trailingAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: columnCenter * 2))
            landscapeLayout.append(ada.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: -columnCenter))
            landscapeLayout.append(ada.topAnchor.constraint(equalTo: logo.bottomAnchor, constant: padding))
            
        case 2:
            // Transition from Mix
            logo.removeFromSuperview()
            hero.removeFromSuperview()
            mixLabel.removeFromSuperview()
            ada.removeFromSuperview()
            
            mainContainer.addSubview(icon)
            mainContainer.addSubview(promptTitleLabel)
            mainContainer.addSubview(promptLabel)
            
            // Selector
            for i in 0..<selectChoicesStr.count {
                let selectBtn = SelectBtn(action: { self.onSelect(index: i) }, strContent: selectChoicesStr[i])
                selectorList.addArrangedSubview(selectBtn)
            }
            mainContainer.addSubview(selectorList)
            continueBtn.configuration?.title = letsGoStr
            continueBtn.isEnabled = false
            
            NSLayoutConstraint.activate([
                // Icon
                icon.widthAnchor.constraint(equalToConstant: 80),
                
                // Welcome big
                promptTitleLabel.centerXAnchor.constraint(equalTo: icon.centerXAnchor),
                promptTitleLabel.topAnchor.constraint(equalTo: icon.bottomAnchor, constant: 20),
                
                // Question
                promptLabel.centerXAnchor.constraint(equalTo: icon.centerXAnchor),
                promptLabel.topAnchor.constraint(equalTo: promptTitleLabel.bottomAnchor),
            ])
            
            portraitLayout.append(icon.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(icon.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor, constant: -150))
            portraitLayout.append(selectorList.topAnchor.constraint(equalTo: promptLabel.bottomAnchor, constant: 40))
            portraitLayout.append(selectorList.leadingAnchor.constraint(equalTo: mainContainer.leadingAnchor, constant: 20))
            portraitLayout.append(selectorList.trailingAnchor.constraint(equalTo: mainContainer.trailingAnchor, constant: -20))
            
            landscapeLayout.append(icon.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: -columnCenter))
            landscapeLayout.append(icon.bottomAnchor.constraint(equalTo: mainContainer.centerYAnchor, constant: 30))
            landscapeLayout.append(selectorList.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor, constant: 30))
            landscapeLayout.append(selectorList.leadingAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            landscapeLayout.append(selectorList.trailingAnchor.constraint(equalTo: mainContainer.safeAreaLayoutGuide.trailingAnchor, constant: -20))
            
        case 3:
            // Transition from Select
            icon.removeFromSuperview()
            promptTitleLabel.removeFromSuperview()
            promptLabel.removeFromSuperview()
            selectorList.removeFromSuperview()
            continueBtn.configuration?.title = doneStr
            
            // Finale
            finalMessage.text = doneMessageStr[userChoice]
            mainContainer.addSubview(finalMessage)
            
            NSLayoutConstraint.activate([
                // Message
                finalMessage.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor),
                finalMessage.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor),
                finalMessage.leadingAnchor.constraint(equalTo: mainContainer.leadingAnchor, constant: padding),
                finalMessage.trailingAnchor.constraint(equalTo: mainContainer.trailingAnchor, constant: -padding),
            ])
            
            // Animate
            let fadeInDuration :CGFloat = 0.3
            
            finalMessage.transform = CGAffineTransform.identity.scaledBy(x: 0.001, y: 0.001)

            switch (userChoice) {
            case 0:
                UIView.animate(withDuration: fadeInDuration, delay: 0, options: .curveEaseOut, animations: {
                    self.finalMessage.transform = CGAffineTransform.identity
                })
            case 1:
                UIView.animate(withDuration: fadeInDuration * 0.8, delay: 0, options: .curveEaseIn, animations: {
                    self.finalMessage.transform = CGAffineTransform.identity.scaledBy(x: 1.1, y: 1.1)
                }) { finished in
                    UIView.animate(withDuration: 0.15, animations: {
                        self.finalMessage.transform = CGAffineTransform.identity
                    })
                }
            case 2:
                UIView.animate(withDuration: fadeInDuration * 0.6, delay: 0, options: .curveEaseIn, animations: {
                    self.finalMessage.transform = CGAffineTransform.identity.scaledBy(x: 1.2, y: 1.2)
                }) { finished in
                    UIView.animate(withDuration: 0.1, animations: {
                        self.finalMessage.transform = CGAffineTransform.identity.scaledBy(x: 0.9, y: 0.9)
                    }) { finished in
                        UIView.animate(withDuration: 0.1, animations: {
                            self.finalMessage.transform = CGAffineTransform.identity
                        }) { finished in
                            UIView.animate(withDuration: 3, animations: {
                                self.finalMessage.transform = CGAffineTransform.identity.scaledBy(x: 1.3, y: 1.3)
                            })
                        }
                    }
                }
            default:
                break
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + fadeInDuration) {
                let particles = Particles()
                particles.confettis(areaSize: self.mainContainer.frame.size, intensity: self.userChoice)
                self.mainContainer.addSubview(particles)
            }
            
            
        case 4:
            // Transition from Finale
            continueBtn.isHidden = true
            finalMessage.removeFromSuperview()
            
            // End screen
            view.addSubview(debugRestartBtn)
            
            NSLayoutConstraint.activate([
                // Debug
                debugRestartBtn.bottomAnchor.constraint(equalTo: view.bottomAnchor),
                debugRestartBtn.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor)
            ])
        default:
            break
        }
        
        onLayoutUpdate(isLandscape: isDeviceLandscape)
    }
    
    @objc func onTapContinue(sender: UIButton) {
        displayPage(pageIndex: self.pageIndex + 1)
    }
    
    @objc func onTapRestart(sender: UIButton) {
        // Reset stuff
        continueBtn.isHidden = false
        continueBtn.configuration?.title = constinueStr
        for view in selectorList.arrangedSubviews {
            view.removeFromSuperview()
            selectorList.removeArrangedSubview(view)
        }
        // Restart at first page
        displayPage(pageIndex: 0)
        debugRestartBtn.removeFromSuperview()
    }
    
    func onSelect(index: Int) {
        for view in selectorList.arrangedSubviews {
            let selectBtn = view as! SelectBtn
            selectBtn.setUnselected()
        }
        
        userChoice = index
        
        if (userChoice >= 0) {
            continueBtn.isEnabled = true
        }
    }
    
    func onLayoutUpdate(isLandscape: Bool) {
        if (isLandscape) {
            NSLayoutConstraint.deactivate(portraitLayoutSetup)
            NSLayoutConstraint.deactivate(portraitLayout)
            NSLayoutConstraint.activate(landscapeLayoutSetup)
            NSLayoutConstraint.activate(landscapeLayout)
        } else {
            NSLayoutConstraint.deactivate(landscapeLayoutSetup)
            NSLayoutConstraint.deactivate(landscapeLayout)
            NSLayoutConstraint.activate(portraitLayoutSetup)
            NSLayoutConstraint.activate(portraitLayout)
        }
    }
}
