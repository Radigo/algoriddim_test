import UIKit

class Particles: UIView {
    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
    }

    required init?(coder: NSCoder) {
        fatalError("init coder has not been implemented")
    }

    func confettis(areaSize: CGSize, intensity: Int) {
        let birthRates :[Float] = [3, 6, 8]
        
        let confettiEmitter = CAEmitterLayer()
        
        confettiEmitter.emitterPosition = CGPoint(x: areaSize.width * 0.5, y: -10)
        confettiEmitter.emitterSize = CGSize(width: areaSize.width, height: 0)
        confettiEmitter.emitterShape = .rectangle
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
            emitterCells.append(makeEmitterCell(color: emitterColor, birthRate: birthRates[intensity]))
        }
        
        confettiEmitter.emitterCells = emitterCells

        self.layer.addSublayer(confettiEmitter)
    }
    
    func makeEmitterCell(color: UIColor, birthRate: Float) -> CAEmitterCell {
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
        cell.spin = 4
        cell.spinRange = 3
        cell.scale = 0.4
        cell.scaleRange = 0.15
        cell.scaleSpeed = -0.05

        cell.contents = UIImage(named: "confetti_0")?.cgImage
        return cell
    }
}
