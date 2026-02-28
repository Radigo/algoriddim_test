import UIKit
import SwiftUI
import Spine

struct SpineAnimationBurst: View {
    var controller = SpineController(
        onInitialized: { controller in
            controller.animationState.setAnimationByName(
                trackIndex: 0,
                animationName: "particles_burst",
                loop: false
            )
        }
    )

    var body: some View {
        SpineView(
            from: .bundle(atlasFileName: "fx.atlas", skeletonFileName: "fx.skel"),
            controller: controller,
            mode: .fit,
            alignment: .center
        ).blendMode(.screen)
    }
}

struct SpineAnimationConverge: View {
    var controller = SpineController(
        onInitialized: { controller in
            controller.animationState.setAnimationByName(
                trackIndex: 0,
                animationName: "particles_converge",
                loop: false
            )
        }
    )

    var body: some View {
        SpineView(
            from: .bundle(atlasFileName: "fx.atlas", skeletonFileName: "fx.skel"),
            controller: controller,
            mode: .fit,
            alignment: .center
        ).blendMode(.screen)
    }
}

class SpineFX: UIView {
    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
    }

    required init?(coder: NSCoder) {
        fatalError("init coder has not been implemented")
    }
    
    func burst(frame: CGRect) {
        let swiftUIView = SpineAnimationBurst() // swiftUIView is View
        let viewCtrl = UIHostingController(rootView: swiftUIView)
        viewCtrl.view.frame = frame
        viewCtrl.view.backgroundColor = UIColor(white: 1, alpha: 0)
        viewCtrl.view.isUserInteractionEnabled = false
        self.addSubview(viewCtrl.view)
    }
    
    func converge(frame: CGRect) {
        let swiftUIView = SpineAnimationConverge() // swiftUIView is View
        let viewCtrl = UIHostingController(rootView: swiftUIView)
        viewCtrl.view.frame = frame
        viewCtrl.view.backgroundColor = UIColor(white: 1, alpha: 0)
        viewCtrl.view.isUserInteractionEnabled = false
        self.addSubview(viewCtrl.view)
    }
}

class Particles: UIView {
    let confettiEmitter = CAEmitterLayer()
    let flashEmitter = CAEmitterLayer()
    
    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
    }

    required init?(coder: NSCoder) {
        fatalError("init coder has not been implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        confettiEmitter.emitterPosition = CGPoint(x: self.frame.width * 0.5, y: self.frame.minY - 10)
        confettiEmitter.emitterSize = CGSize(width: self.frame.width, height: 0)
        flashEmitter.emitterPosition = CGPoint(x: self.frame.midX, y: self.frame.midY)
        flashEmitter.emitterSize = CGSize(width: self.frame.width, height: self.frame.height)
    }
    
    func stopEmitters() {
        confettiEmitter.lifetime = 0
        flashEmitter.lifetime = 0
    }

    func confettis(areaSize: CGSize, intensity: Int) {
        let birthRates :[Float] = [3, 6, 8]
        
        confettiEmitter.emitterShape = .rectangle
        confettiEmitter.emitterMode = .surface
        confettiEmitter.lifetime = 1
        
        let emitterColors = [
            UIColor(red: 240/255, green: 183/255, blue: 24/255, alpha: 1),
            UIColor(red: 240/255, green: 151/255, blue: 24/255, alpha: 1),
            UIColor(red: 240/255, green: 212/255, blue: 24/255, alpha: 1),
        ]
        
        var emitterCells :[CAEmitterCell] = []
        
        for emitterColor in emitterColors {
            emitterCells.append(makeConfettiEmitterCell(color: emitterColor, birthRate: birthRates[intensity]))
        }
        
        confettiEmitter.emitterCells = emitterCells
        
        self.layer.addSublayer(confettiEmitter)
    }
    
    func makeConfettiEmitterCell(color: UIColor, birthRate: Float) -> CAEmitterCell {
        let cell = CAEmitterCell()
        cell.birthRate = birthRate
        cell.lifetime = 5
        cell.lifetimeRange = 0
        cell.color = color.cgColor
        cell.velocity = 60
        cell.yAcceleration = 20
        cell.velocityRange = 40
        cell.emissionLongitude = CGFloat.pi / 2
        cell.emissionRange = CGFloat.pi / 3
        cell.spin = 0
        cell.spinRange = 4
        cell.scale = 0.4
        cell.scaleRange = 0.15
        cell.scaleSpeed = -0.05

        cell.contents = UIImage(named: "confetti_0")?.cgImage
        return cell
    }
    
    func flashes(areaSize: CGSize) {
        flashEmitter.emitterShape = .rectangle
        flashEmitter.emitterMode = .surface
        flashEmitter.lifetime = 1
        
        let cell = CAEmitterCell()
        cell.birthRate = 30
        cell.lifetime = 0.5
        cell.lifetimeRange = 0
        cell.color = CGColor(red: 1, green: 1, blue: 1, alpha: 0)
        cell.velocity = 0
        cell.velocityRange = 40
        cell.emissionLongitude = CGFloat.pi / 2
        cell.emissionRange = 0
        cell.scale = 0.7
        cell.scaleRange = 0.3
        cell.scaleSpeed = -1.5
        cell.alphaSpeed = 10
        
        cell.contents = UIImage(named: "glow_0")?.cgImage
        
        flashEmitter.emitterCells = [cell]
        
        self.layer.addSublayer(flashEmitter)
    }
}
