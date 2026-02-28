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
    
    var fadeInDuration = 0.15
    var fadeOutDuration = 0.1
    var scaleOutDuration = 0.25
    var scaleOutValue = 1.8
                           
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
    
    private lazy var particles: Particles = {
        let particles = Particles()
        particles.translatesAutoresizingMaskIntoConstraints = false
        return particles
    }()
    
    private lazy var spineAnimation: SpineFX = {
        let spineFx = SpineFX()
        spineFx.translatesAutoresizingMaskIntoConstraints = false
        return spineFx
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
        
        // BG
        portraitLayoutSetup.append(bg.topAnchor.constraint(equalTo: view.topAnchor))
        portraitLayoutSetup.append(bg.bottomAnchor.constraint(equalTo: view.bottomAnchor))
        portraitLayoutSetup.append(bg.leadingAnchor.constraint(equalTo: view.leadingAnchor))
        portraitLayoutSetup.append(bg.trailingAnchor.constraint(equalTo: view.trailingAnchor))
        // Bottom Container
        portraitLayoutSetup.append(bottomContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor))
        portraitLayoutSetup.append(bottomContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor))
        portraitLayoutSetup.append(bottomContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor))
        portraitLayoutSetup.append(bottomContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -bottomContainerHeightPortrait))
        // Main Container
        portraitLayoutSetup.append(mainContainer.topAnchor.constraint(equalTo: view.topAnchor))
        portraitLayoutSetup.append(mainContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor))
        portraitLayoutSetup.append(mainContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor))
        portraitLayoutSetup.append(mainContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -bottomContainerHeightPortrait))
        // Continue btn
        portraitLayoutSetup.append(continueBtn.topAnchor.constraint(equalTo: bottomContainer.topAnchor, constant: 10))
        portraitLayoutSetup.append(continueBtn.heightAnchor.constraint(equalToConstant: 44))
        portraitLayoutSetup.append(continueBtn.leadingAnchor.constraint(equalTo: bottomContainer.leadingAnchor, constant: padding))
        portraitLayoutSetup.append(continueBtn.trailingAnchor.constraint(equalTo: bottomContainer.trailingAnchor, constant: -padding))
        // Page Control
        portraitLayoutSetup.append(pageList.centerXAnchor.constraint(equalTo: bottomContainer.centerXAnchor))
        portraitLayoutSetup.append(pageList.centerYAnchor.constraint(equalTo: bottomContainer.bottomAnchor, constant: -padding))
        
        // BG
        landscapeLayoutSetup.append(bg.topAnchor.constraint(equalTo: view.topAnchor))
        landscapeLayoutSetup.append(bg.bottomAnchor.constraint(equalTo: view.bottomAnchor))
        landscapeLayoutSetup.append(bg.leadingAnchor.constraint(equalTo: view.leadingAnchor))
        landscapeLayoutSetup.append(bg.trailingAnchor.constraint(equalTo: view.trailingAnchor))
        // Bottom Container
        landscapeLayoutSetup.append(bottomContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor))
        landscapeLayoutSetup.append(bottomContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor))
        landscapeLayoutSetup.append(bottomContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor))
        landscapeLayoutSetup.append(bottomContainer.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -bottomContainerHeightLandscape))
        // Main Container
        landscapeLayoutSetup.append(mainContainer.topAnchor.constraint(equalTo: view.topAnchor))
        landscapeLayoutSetup.append(mainContainer.leadingAnchor.constraint(equalTo: view.leadingAnchor))
        landscapeLayoutSetup.append(mainContainer.trailingAnchor.constraint(equalTo: view.trailingAnchor))
        landscapeLayoutSetup.append(mainContainer.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -bottomContainerHeightLandscape))
        // Continue btn
        landscapeLayoutSetup.append(continueBtn.topAnchor.constraint(equalTo: bottomContainer.topAnchor, constant: 10))
        landscapeLayoutSetup.append(continueBtn.heightAnchor.constraint(equalToConstant: 44))
        landscapeLayoutSetup.append(continueBtn.leadingAnchor.constraint(equalTo: bottomContainer.leadingAnchor, constant: 200))
        landscapeLayoutSetup.append(continueBtn.trailingAnchor.constraint(equalTo: bottomContainer.trailingAnchor, constant: -200))
        // Page Control
        landscapeLayoutSetup.append(pageList.centerXAnchor.constraint(equalTo: bottomContainer.centerXAnchor))
        landscapeLayoutSetup.append(pageList.centerYAnchor.constraint(equalTo: bottomContainer.bottomAnchor, constant: -padding))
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
            // Init transition
            continueBtn.transform = CGAffineTransform.init(translationX: 0, y: 50)
            continueBtn.alpha = 0
            UIView.animate(withDuration: fadeInDuration, delay: 0.3, options: .curveEaseOut, animations: {
                self.continueBtn.transform = CGAffineTransform.identity
                self.continueBtn.alpha = 1
            })
            
            // Welcome
            mainContainer.addSubview(logo)
            mainContainer.addSubview(welcomeLabel)
            
            // Logo
            portraitLayout.append(logo.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(logo.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            portraitLayout.append(logo.widthAnchor.constraint(equalToConstant: 212))
            
            // Welcome label
            portraitLayout.append(welcomeLabel.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(welcomeLabel.bottomAnchor.constraint(equalTo: mainContainer.bottomAnchor, constant: -padding))
            
            // Logo
            landscapeLayout.append(logo.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            landscapeLayout.append(logo.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            landscapeLayout.append(logo.widthAnchor.constraint(equalToConstant: 212))
            
            // Welcome label
            landscapeLayout.append(welcomeLabel.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            landscapeLayout.append(welcomeLabel.bottomAnchor.constraint(equalTo: mainContainer.bottomAnchor, constant: -padding))
            
        case 1:
            // Transition from Welcome
            logo.removeFromSuperview()
            UIView.animate(withDuration: fadeOutDuration, delay: 0, options: .curveEaseOut, animations: {
                self.welcomeLabel.transform = CGAffineTransform.init(translationX: 0, y: 50)
                self.welcomeLabel.alpha = 0
            }, completion: { _ in
                self.welcomeLabel.removeFromSuperview()
            })
            
            // Mix
            view.addSubview(logo)
            view.addSubview(hero)
            view.addSubview(mixLabel)
            view.addSubview(ada)
            
            logo.transform = CGAffineTransform.init(translationX: 0, y: 100)
            logo.alpha = 0
            UIView.animate(withDuration: fadeInDuration, delay: 0, options: .curveEaseOut, animations: {
                self.logo.transform = CGAffineTransform.identity
                self.logo.alpha = 1
            })
            
            hero.transform = CGAffineTransform.init(translationX: 0, y: 50)
            hero.alpha = 0
            UIView.animate(withDuration: fadeInDuration, delay: 0.05, options: .curveEaseOut, animations: {
                self.hero.transform = CGAffineTransform.identity
                self.hero.alpha = 1
            })
            
            mixLabel.transform = CGAffineTransform.init(translationX: 0, y: -50)
            mixLabel.alpha = 0
            UIView.animate(withDuration: fadeInDuration, delay: 0.1, options: .curveEaseOut, animations: {
                self.mixLabel.transform = CGAffineTransform.identity
                self.mixLabel.alpha = 1
            })
            
            ada.transform = CGAffineTransform.init(translationX: 0, y: -100)
            ada.alpha = 0
            UIView.animate(withDuration: fadeInDuration, delay: 0.15, options: .curveEaseOut, animations: {
                self.ada.transform = CGAffineTransform.identity
                self.ada.alpha = 1
            })
            
            // Logo
            portraitLayout.append(logo.widthAnchor.constraint(equalToConstant: 212))
            portraitLayout.append(logo.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(logo.bottomAnchor.constraint(equalTo: hero.topAnchor, constant: -padding))
            // Hero
            portraitLayout.append(hero.widthAnchor.constraint(equalToConstant: 310))
            portraitLayout.append(hero.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(hero.bottomAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            // Mix
            portraitLayout.append(mixLabel.topAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            portraitLayout.append(mixLabel.leadingAnchor.constraint(equalTo: mainContainer.leadingAnchor, constant: padding))
            portraitLayout.append(mixLabel.trailingAnchor.constraint(equalTo: mainContainer.trailingAnchor, constant: -padding))
            // Ada
            portraitLayout.append(ada.widthAnchor.constraint(equalToConstant: 202))
            portraitLayout.append(ada.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(ada.topAnchor.constraint(equalTo: mixLabel.bottomAnchor, constant: padding))
            
            // Logo
            landscapeLayout.append(logo.widthAnchor.constraint(equalToConstant: 212))
            landscapeLayout.append(logo.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: -columnCenter))
            landscapeLayout.append(logo.bottomAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            // Hero
            landscapeLayout.append(hero.widthAnchor.constraint(equalToConstant: 310))
            landscapeLayout.append(hero.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: columnCenter))
            landscapeLayout.append(hero.bottomAnchor.constraint(equalTo: mainContainer.centerYAnchor, constant: 60))
            // Mix
            landscapeLayout.append(mixLabel.topAnchor.constraint(equalTo: hero.bottomAnchor, constant: -20))
            landscapeLayout.append(mixLabel.leadingAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            landscapeLayout.append(mixLabel.trailingAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: columnCenter * 2))
            // Ada
            landscapeLayout.append(ada.widthAnchor.constraint(equalToConstant: 202))
            landscapeLayout.append(ada.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: -columnCenter))
            landscapeLayout.append(ada.topAnchor.constraint(equalTo: logo.bottomAnchor, constant: padding))
            
        case 2:
            // Transition from Mix
            UIView.animate(withDuration: fadeOutDuration, delay: 0, options: .curveEaseOut, animations: {
                self.logo.transform = CGAffineTransform.init(translationX: -500, y: 0)
                self.logo.alpha = 0
            }, completion: { _ in
                self.logo.removeFromSuperview()
            })
            UIView.animate(withDuration: fadeOutDuration, delay: 0, options: .curveEaseOut, animations: {
                self.hero.transform = CGAffineTransform.init(translationX: -500, y: 0)
                self.hero.alpha = 0
            }, completion: { _ in
                self.hero.removeFromSuperview()
            })
            UIView.animate(withDuration: fadeOutDuration, delay: 0, options: .curveEaseOut, animations: {
                self.mixLabel.transform = CGAffineTransform.init(translationX: -500, y: 0)
                self.mixLabel.alpha = 0
            }, completion: { _ in
                self.mixLabel.removeFromSuperview()
            })
            UIView.animate(withDuration: fadeOutDuration, delay: 0, options: .curveEaseOut, animations: {
                self.ada.transform = CGAffineTransform.init(translationX: -500, y: 0)
                self.ada.alpha = 0
            }, completion: { _ in
                self.ada.removeFromSuperview()
            })
            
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
            
            icon.transform = CGAffineTransform.init(translationX: 500, y: 0)
            icon.alpha = 0
            UIView.animate(withDuration: fadeInDuration, delay: 0, options: .curveEaseOut, animations: {
                self.icon.transform = CGAffineTransform.identity
                self.icon.alpha = 1
            })
            
            promptTitleLabel.transform = CGAffineTransform.init(translationX: 500, y: 0)
            promptTitleLabel.alpha = 0
            UIView.animate(withDuration: fadeInDuration, delay: 0.05, options: .curveEaseOut, animations: {
                self.promptTitleLabel.transform = CGAffineTransform.identity
                self.promptTitleLabel.alpha = 1
            })
            
            promptLabel.transform = CGAffineTransform.init(translationX: 500, y: 0)
            promptLabel.alpha = 0
            UIView.animate(withDuration: fadeInDuration, delay: 0.1, options: .curveEaseOut, animations: {
                self.promptLabel.transform = CGAffineTransform.identity
                self.promptLabel.alpha = 1
            })
            
            selectorList.transform = CGAffineTransform.init(translationX: 500, y: 0)
            selectorList.alpha = 0
            UIView.animate(withDuration: fadeInDuration, delay: 0.15, options: .curveEaseOut, animations: {
                self.selectorList.transform = CGAffineTransform.identity
                self.selectorList.alpha = 1
            })
            
            // Icon
            portraitLayout.append(icon.widthAnchor.constraint(equalToConstant: 80))
            portraitLayout.append(icon.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(icon.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor, constant: -150))
            // Welcome big
            portraitLayout.append(promptTitleLabel.centerXAnchor.constraint(equalTo: icon.centerXAnchor))
            portraitLayout.append(promptTitleLabel.topAnchor.constraint(equalTo: icon.bottomAnchor, constant: 20))
            // Question
            portraitLayout.append(promptLabel.centerXAnchor.constraint(equalTo: icon.centerXAnchor))
            portraitLayout.append(promptLabel.topAnchor.constraint(equalTo: promptTitleLabel.bottomAnchor))
            // Selector List
            portraitLayout.append(selectorList.topAnchor.constraint(equalTo: promptLabel.bottomAnchor, constant: 40))
            portraitLayout.append(selectorList.leadingAnchor.constraint(equalTo: mainContainer.leadingAnchor, constant: 20))
            portraitLayout.append(selectorList.trailingAnchor.constraint(equalTo: mainContainer.trailingAnchor, constant: -20))
            
            // Icon
            landscapeLayout.append(icon.widthAnchor.constraint(equalToConstant: 80))
            landscapeLayout.append(icon.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor, constant: -columnCenter))
            landscapeLayout.append(icon.bottomAnchor.constraint(equalTo: mainContainer.centerYAnchor, constant: 30))
            // Welcome big
            landscapeLayout.append(promptTitleLabel.centerXAnchor.constraint(equalTo: icon.centerXAnchor))
            landscapeLayout.append(promptTitleLabel.topAnchor.constraint(equalTo: icon.bottomAnchor, constant: 20))
            // Question
            landscapeLayout.append(promptLabel.centerXAnchor.constraint(equalTo: icon.centerXAnchor))
            landscapeLayout.append(promptLabel.topAnchor.constraint(equalTo: promptTitleLabel.bottomAnchor))
            // Selector List
            landscapeLayout.append(selectorList.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor, constant: 30))
            landscapeLayout.append(selectorList.leadingAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            landscapeLayout.append(selectorList.trailingAnchor.constraint(equalTo: mainContainer.safeAreaLayoutGuide.trailingAnchor, constant: -20))
            
        case 3:
            // Transition from Select
            UIView.animate(withDuration: scaleOutDuration, delay: 0, options: .curveEaseOut, animations: {
                if (self.isDeviceLandscape) {
                    self.icon.transform = CGAffineTransform(translationX: -500, y: 0)
                } else {
                    self.icon.transform = CGAffineTransform(translationX: 0, y: -100)
                }
                self.icon.alpha = 0
                
                if (self.isDeviceLandscape) {
                    self.promptTitleLabel.transform = CGAffineTransform(translationX: -500, y: 0)
                } else {
                    self.promptTitleLabel.transform = CGAffineTransform(translationX: 0, y: -50)
                }
                self.promptTitleLabel.alpha = 0
                
                if (self.isDeviceLandscape) {
                    self.promptLabel.transform = CGAffineTransform(translationX: -500, y: 0)
                } else {
                    self.promptLabel.transform = CGAffineTransform(translationX: 0, y: 0)
                }
                self.promptLabel.alpha = 0
                
                if (self.isDeviceLandscape) {
                    self.selectorList.transform = CGAffineTransform(translationX: 500, y: 0)
                } else {
                    self.selectorList.transform = CGAffineTransform(translationX: 0, y: 100)
                }
                self.selectorList.alpha = 0
            }, completion: { _ in
                self.icon.removeFromSuperview()
                self.promptTitleLabel.removeFromSuperview()
                self.promptLabel.removeFromSuperview()
                self.selectorList.removeFromSuperview()
            })
            continueBtn.configuration?.title = doneStr
            
            // Finale
            finalMessage.text = doneMessageStr[userChoice]
            mainContainer.addSubview(finalMessage)
            mainContainer.addSubview(particles)
            particles.stopEmitters()
            
            // Message
            portraitLayout.append(finalMessage.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            portraitLayout.append(finalMessage.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            portraitLayout.append(finalMessage.leadingAnchor.constraint(equalTo: mainContainer.leadingAnchor, constant: padding))
            portraitLayout.append(finalMessage.trailingAnchor.constraint(equalTo: mainContainer.trailingAnchor, constant: -padding * 2))
            
            // Particles
            
            portraitLayout.append(particles.topAnchor.constraint(equalTo: mainContainer.topAnchor))
            portraitLayout.append(particles.bottomAnchor.constraint(equalTo: mainContainer.bottomAnchor))
            portraitLayout.append(particles.leadingAnchor.constraint(equalTo: mainContainer.leadingAnchor))
            portraitLayout.append(particles.trailingAnchor.constraint(equalTo: mainContainer.trailingAnchor))
            
            // Message
            landscapeLayout.append(finalMessage.centerXAnchor.constraint(equalTo: mainContainer.centerXAnchor))
            landscapeLayout.append(finalMessage.centerYAnchor.constraint(equalTo: mainContainer.centerYAnchor))
            landscapeLayout.append(finalMessage.leadingAnchor.constraint(equalTo: mainContainer.leadingAnchor, constant: padding))
            landscapeLayout.append(finalMessage.trailingAnchor.constraint(equalTo: mainContainer.trailingAnchor, constant: -padding * 4))
            
            // Particles
            landscapeLayout.append(particles.topAnchor.constraint(equalTo: mainContainer.topAnchor))
            landscapeLayout.append(particles.bottomAnchor.constraint(equalTo: mainContainer.bottomAnchor))
            landscapeLayout.append(particles.leadingAnchor.constraint(equalTo: mainContainer.leadingAnchor))
            landscapeLayout.append(particles.trailingAnchor.constraint(equalTo: mainContainer.trailingAnchor))
            
            // Animate
            
            // Target perspective will be the same for all choices
            var targetPerspectiveTransform = CATransform3DIdentity
            targetPerspectiveTransform.m34 = -0.002// Affect projection to increase perspective
            // Slight offset to the right to compensate perspective
            targetPerspectiveTransform = CATransform3DRotate(targetPerspectiveTransform, -0.2 * .pi, -1.0, 1.0, -0.2)
            targetPerspectiveTransform = CATransform3DScale(targetPerspectiveTransform, 1, 1, 1)

            switch (userChoice) {
            case 0:
                mainContainer.addSubview(spineAnimation)
                spineAnimation.burst(frame: mainContainer.frame)
                
                var initPerspectiveTransform = CATransform3DIdentity
                initPerspectiveTransform = CATransform3DScale(CATransform3DIdentity, 0.01, 0.01, 0.01)
                finalMessage.transform3D = initPerspectiveTransform
                
                UIView.animate(withDuration: 0.2, delay: 0, options: .curveEaseOut, animations: {
                    var perspectiveTransform = targetPerspectiveTransform
                    perspectiveTransform = CATransform3DScale(perspectiveTransform, 1.2, 1.2, 1.2)
                    self.finalMessage.transform3D = perspectiveTransform
                }) { finished in
                    UIView.animate(withDuration: 0.1, animations: {
                        self.finalMessage.transform3D = targetPerspectiveTransform
                    }) { finished in
                        UIView.animate(withDuration: 3, delay: 0, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
                            self.finalMessage.transform3D = CATransform3DScale(targetPerspectiveTransform, 1.1, 1.1, 1.1)
                        })
                    }
                }
            case 1:
                mainContainer.addSubview(spineAnimation)
                spineAnimation.converge(frame: mainContainer.frame)
                
                var initPerspectiveTransform = CATransform3DIdentity
                initPerspectiveTransform = CATransform3DRotate(initPerspectiveTransform, -0.5 * .pi, 0, 1, 0)
                finalMessage.transform3D = initPerspectiveTransform
                
                UIView.animate(withDuration: 0.2, delay: 0.9, options: .curveEaseOut, animations: {
                    var perspectiveTransform = targetPerspectiveTransform
                    perspectiveTransform = CATransform3DScale(perspectiveTransform, 1.2, 1.2, 1.2)
                    self.finalMessage.transform3D = perspectiveTransform
                }) { finished in
                    UIView.animate(withDuration: 0.1, animations: {
                        self.finalMessage.transform3D = targetPerspectiveTransform
                    }) { finished in
                        UIView.animate(withDuration: 3, delay: 0, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
                            self.finalMessage.transform3D = CATransform3DScale(targetPerspectiveTransform, 1.1, 1.1, 1.1)
                        })
                    }
                }
            case 2:
                var initPerspectiveTransform = CATransform3DIdentity
                initPerspectiveTransform.m34 = -0.1
                initPerspectiveTransform = CATransform3DRotate(initPerspectiveTransform, -0.3 * .pi, -1, 1, 0.2)
                initPerspectiveTransform = CATransform3DScale(initPerspectiveTransform, 5, 5, 5)
                finalMessage.transform3D = initPerspectiveTransform
                finalMessage.alpha = 0
                
                UIView.animate(withDuration: 1, delay: 0, options: .curveEaseOut, animations: {
                    self.finalMessage.transform3D = targetPerspectiveTransform
                    self.finalMessage.alpha = 1
                }) { finished in
                    UIView.animate(withDuration: 3, delay: 0, options: [.repeat, .autoreverse, .curveEaseInOut], animations: {
                        self.finalMessage.transform3D = CATransform3DScale(targetPerspectiveTransform, 1.1, 1.1, 1.1)
                    })
                }
            default:
                break
            }
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                self.particles.confettis(areaSize: self.mainContainer.frame.size, intensity: self.userChoice)
                if (self.userChoice > 1) {
                    self.particles.flashes(areaSize: self.mainContainer.frame.size)
                }
                
                // Unpleasant solution to avoir particles popping out when emitted (it seems that emitter has started emitting before we call him)
                self.particles.alpha = 0
                UIView.animate(withDuration: 0.5, animations: {
                    self.particles.alpha = 1
                })
            }
            
        case 4:
            // Transition from Finale
            continueBtn.isHidden = true
            finalMessage.removeFromSuperview()
            particles.stopEmitters()
            particles.removeFromSuperview()
            spineAnimation.removeFromSuperview()
            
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
        logo.transform = CGAffineTransform.identity
        logo.alpha = 1
        welcomeLabel.transform = CGAffineTransform.identity
        welcomeLabel.alpha = 1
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
