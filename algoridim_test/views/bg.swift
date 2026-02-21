import UIKit

class GradientBG: UIView {
    override class var layerClass: AnyClass { CAGradientLayer.self }
    var gradientLayer: CAGradientLayer { layer as! CAGradientLayer }
    var startColor: UIColor = UIColor(red: 2/255, green: 2/255, blue: 3/255, alpha: 1)
    var endColor: UIColor = UIColor(red: 80/255, green: 80/255, blue: 115/255, alpha: 1)
    var startPoint = CGPoint.zero
    var endPoint = CGPoint(x: 0, y: 1)

    override init(frame: CGRect = .zero) {
        super.init(frame: frame)
        configure()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        configure()
    }

    func configure() {
        gradientLayer.colors = [startColor.cgColor, endColor.cgColor]
        gradientLayer.startPoint = startPoint
        gradientLayer.endPoint = endPoint
    }
}
