//
//  IslandVisuals.swift
//  kittyvamp
//

import CoreGraphics
import SpriteKit

enum IslandVisuals {

    static func makeWaterBackdrop(size: CGSize) -> SKSpriteNode {
        let n = SKSpriteNode(color: SKColor(red: 0.22, green: 0.48, blue: 0.72, alpha: 1), size: size)
        n.zPosition = -300
        return n
    }

    /// Клин 120°: центр (0,0), от startAngle против часов.
    static func sectorPath(radius: CGFloat, startAngle: CGFloat, endAngle: CGFloat) -> CGPath {
        let path = CGMutablePath()
        path.move(to: .zero)
        path.addArc(center: .zero, radius: radius, startAngle: startAngle, endAngle: endAngle, clockwise: false)
        path.closeSubpath()
        return path
    }

    static func buildLandLayers(radius: CGFloat) -> SKNode {
        let root = SKNode()
        root.zPosition = -200
        // База — тёплый «газон»
        let base = SKShapeNode(path: CGPath(ellipseIn: CGRect(x: -radius, y: -radius, width: radius * 2, height: radius * 2), transform: nil))
        base.fillColor = SKColor(red: 0.45, green: 0.72, blue: 0.42, alpha: 1)
        base.strokeColor = SKColor(red: 0.2, green: 0.45, blue: 0.22, alpha: 0.35)
        base.lineWidth = 6
        root.addChild(base)

        let tints: [SKColor] = [
            SKColor(red: 0.92, green: 0.78, blue: 0.42, alpha: 0.38), // пустыня
            SKColor(red: 0.2, green: 0.55, blue: 0.28, alpha: 0.45),  // лес
            SKColor(red: 0.85, green: 0.92, blue: 0.98, alpha: 0.42) // зима
        ]
        for i in 0..<3 {
            let start = CGFloat(i) * (2 * .pi / 3) - .pi / 2
            let end = start + (2 * .pi / 3)
            let wedge = SKShapeNode(path: sectorPath(radius: radius * 1.02, startAngle: start, endAngle: end))
            wedge.fillColor = tints[i]
            wedge.strokeColor = .clear
            wedge.zPosition = 1
            wedge.alpha = 1
            root.addChild(wedge)
        }

        // Островок дракона
        let d = SKShapeNode(circleOfRadius: WorldConfig.dragonIslandRadius)
        d.position = WorldConfig.dragonIslandCenter
        d.fillColor = SKColor(red: 0.55, green: 0.35, blue: 0.22, alpha: 1)
        d.strokeColor = SKColor(red: 0.95, green: 0.55, blue: 0.2, alpha: 0.5)
        d.lineWidth = 5
        d.zPosition = 2
        root.addChild(d)

        // Мост
        let b = SKShapeNode(rect: WorldConfig.bridgeRect, cornerRadius: 18)
        b.fillColor = SKColor(red: 0.72, green: 0.58, blue: 0.4, alpha: 1)
        b.strokeColor = SKColor(red: 0.35, green: 0.25, blue: 0.15, alpha: 0.4)
        b.lineWidth = 3
        b.zPosition = 3
        root.addChild(b)

        return root
    }

    /// Тропинки — лёгкий «узор» по радиусам и кольцу (читаемость как в Cat Quest).
    static func buildTrails(radius: CGFloat) -> SKNode {
        let n = SKNode()
        n.zPosition = -150
        for i in 0..<6 {
            let ang = CGFloat(i) / 6 * 2 * .pi
            let path = CGMutablePath()
            path.move(to: CGPoint(x: cos(ang) * 180, y: sin(ang) * 180))
            path.addLine(to: CGPoint(x: cos(ang) * (radius - 80), y: sin(ang) * (radius - 80)))
            let line = SKShapeNode(path: path)
            line.strokeColor = SKColor(red: 0.35, green: 0.25, blue: 0.12, alpha: 0.25)
            line.lineWidth = 14
            line.lineCap = .round
            n.addChild(line)
        }
        let ring = SKShapeNode(circleOfRadius: radius * 0.55)
        ring.strokeColor = SKColor(red: 0.35, green: 0.25, blue: 0.12, alpha: 0.15)
        ring.fillColor = .clear
        ring.lineWidth = 10
        n.addChild(ring)
        return n
    }
}
