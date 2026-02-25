import UIKit
import Spine

class Particles: UIView {
    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
    }

    required init?(coder: NSCoder) {
        fatalError("init coder has not been implemented")
    }

    func confettis(areaSize : CGSize, intensity: Int) {
        let numBursts :[Int] = [4, 5, 6]
        let birthRates :[Float] = [3, 6, 8]
        
        for i in 0..<numBursts[intensity] {
            let delay :CGFloat = CGFloat(i) * 0.2
            let lifeTime :Float = (i < 4) ? 1.5 : 4
            
            DispatchQueue.main.asyncAfter(deadline: .now() + delay) {
                self.emitConfettis(origin: CGPoint(x: areaSize.width * 0.2 + Double.random(in: 0...areaSize.width * 0.8), y: areaSize.height * 0.3 + Double.random(in: 0...areaSize.height * 0.6)),
                                   lifeTime: lifeTime,
                                   birthRate: birthRates[intensity],
                                   intenstity: intensity
                )
            }
        }
        
    //TODO: use flash to pop flashes randomly on the screen at intensity > 1
    }
    
    func emitConfettis(origin: CGPoint, lifeTime: Float, birthRate: Float, intenstity: Int) {
        let confettiEmitter = CAEmitterLayer()
        
        confettiEmitter.emitterPosition = origin
        confettiEmitter.emitterShape = .circle
        confettiEmitter.emitterSize = CGSize(width: 10, height: 10)
        confettiEmitter.emitterMode = .surface
        
        let emitterColors = [
            //UIColor(red: 37/255, green: 177/255, blue: 104/255, alpha: 1),
            //UIColor(red: 37/255, green: 107/255, blue: 212/255, alpha: 1),
            UIColor(red: 240/255, green: 183/255, blue: 24/255, alpha: 1),
            UIColor(red: 240/255, green: 151/255, blue: 24/255, alpha: 1),
            UIColor(red: 240/255, green: 212/255, blue: 24/255, alpha: 1),
        ]
        
        var emitterCells :[CAEmitterCell] = []
        
        for emitterColor in emitterColors {
            emitterCells.append(makeEmitterCell(color: emitterColor, lifeTime: lifeTime, birthRate: birthRate))
        }
        
        confettiEmitter.emitterCells = emitterCells

        self.layer.addSublayer(confettiEmitter)
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.001) {
            confettiEmitter.birthRate = 0
        }
        
        if (intenstity > 0) {
            burst(origin: origin)
        }
        
        // TODO: add a small white flash to pump up the confetti
        flash(origin: origin, scale: 0.5)
    }
    
    func makeEmitterCell(color: UIColor, lifeTime: Float, birthRate: Float) -> CAEmitterCell {
        let cell = CAEmitterCell()
        cell.birthRate = birthRate
        cell.lifetime = lifeTime
        cell.lifetimeRange = 0
        cell.color = color.cgColor
        cell.velocity = 200
        cell.yAcceleration = 200
        cell.velocityRange = 50
        cell.emissionLongitude = -CGFloat.pi / 2
        cell.emissionRange = CGFloat.pi / 3
        cell.spin = 4
        cell.spinRange = 3
        cell.scale = 0.3
        cell.scaleRange = 0.15
        cell.scaleSpeed = -0.05

        cell.contents = UIImage(named: "confetti_0")?.cgImage
        return cell
    }
    
    func burst(origin: CGPoint) {
        var imageSequence :[UIImage] = []
        for i in 0...4 {
            let image = UIImage(named: "ImpactPurple_" + String(i))!
            imageSequence.append(image)
        }
        
        let burstView :UIImageView = UIImageView()
        burstView.translatesAutoresizingMaskIntoConstraints = false
        burstView.animationImages = imageSequence
        burstView.animationDuration = 0.3
        burstView.animationRepeatCount = 1
        
        burstView.transform = CGAffineTransform.identity.rotated(by: CGFloat.random(in: 0...CGFloat.pi * 2))
        burstView.transform = CGAffineTransform.identity.scaledBy(x: 1, y: 1)
        
        burstView.startAnimating()
        
        self.addSubview(burstView)
        
        NSLayoutConstraint.activate([
            burstView.centerXAnchor.constraint(equalTo: self.centerXAnchor, constant: origin.x),
            burstView.centerYAnchor.constraint(equalTo: self.centerYAnchor, constant: origin.y),
        ])
    }
    
    func flash(origin: CGPoint, scale: CGFloat) {
        
    }
}
