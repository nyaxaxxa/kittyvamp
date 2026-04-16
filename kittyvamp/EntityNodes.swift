//
//  EntityNodes.swift
//  kittyvamp
//

import SpriteKit

enum EntityNodes {

    static func makePlayer() -> SKNode {
        let root = SKNode()
        let body = SKShapeNode(ellipseOf: CGSize(width: 52, height: 40))
        body.fillColor = SKColor(red: 0.15, green: 0.1, blue: 0.12, alpha: 1)
        body.strokeColor = SKColor(white: 0.1, alpha: 1)
        body.lineWidth = 2
        body.zPosition = 1
        root.addChild(body)

        let cape = SKShapeNode(path: {
            let p = CGMutablePath()
            p.move(to: CGPoint(x: -18, y: 8))
            p.addLine(to: CGPoint(x: -40, y: -22))
            p.addLine(to: CGPoint(x: -12, y: -12))
            p.closeSubpath()
            return p
        }())
        cape.fillColor = SKColor(red: 0.55, green: 0.08, blue: 0.12, alpha: 1)
        cape.strokeColor = .clear
        cape.zPosition = 0
        root.addChild(cape)

        let earL = SKShapeNode(rectOf: CGSize(width: 12, height: 16), cornerRadius: 3)
        earL.position = CGPoint(x: -14, y: 22)
        earL.fillColor = SKColor(red: 0.12, green: 0.1, blue: 0.11, alpha: 1)
        earL.strokeColor = SKColor(white: 0.15, alpha: 1)
        earL.lineWidth = 1
        root.addChild(earL)
        let earR = earL.copy() as! SKShapeNode
        earR.position = CGPoint(x: 14, y: 22)
        root.addChild(earR)

        let eyeL = SKShapeNode(circleOfRadius: 4)
        eyeL.fillColor = SKColor(red: 1, green: 0.92, blue: 0.35, alpha: 1)
        eyeL.strokeColor = SKColor(red: 0.4, green: 0.25, blue: 0.05, alpha: 1)
        eyeL.lineWidth = 1
        eyeL.position = CGPoint(x: -10, y: 6)
        root.addChild(eyeL)
        let eyeR = eyeL.copy() as! SKShapeNode
        eyeR.position = CGPoint(x: 10, y: 6)
        root.addChild(eyeR)

        let fang = SKShapeNode(rectOf: CGSize(width: 4, height: 7), cornerRadius: 1)
        fang.fillColor = SKColor(white: 0.95, alpha: 1)
        fang.strokeColor = .clear
        fang.position = CGPoint(x: -3, y: -10)
        root.addChild(fang)
        let fang2 = fang.copy() as! SKShapeNode
        fang2.position = CGPoint(x: 3, y: -10)
        root.addChild(fang2)

        root.physicsBody = {
            let b = SKPhysicsBody(circleOfRadius: WorldConfig.playerRadius)
            b.isDynamic = false
            b.affectedByGravity = false
            b.categoryBitMask = 1
            b.collisionBitMask = 0
            b.contactTestBitMask = 0
            return b
        }()
        return root
    }

    static func makeMouse() -> SKNode {
        let root = SKNode()
        let body = SKShapeNode(ellipseOf: CGSize(width: 40, height: 32))
        body.fillColor = SKColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1)
        body.strokeColor = SKColor(white: 0.25, alpha: 1)
        body.lineWidth = 2
        root.addChild(body)

        let tail = SKShapeNode(path: {
            let p = CGMutablePath()
            p.move(to: CGPoint(x: -20, y: 0))
            p.addQuadCurve(to: CGPoint(x: -45, y: 18), control: CGPoint(x: -35, y: -10))
            return p
        }())
        tail.strokeColor = SKColor(white: 0.35, alpha: 1)
        tail.lineWidth = 4
        root.addChild(tail)

        let ear = SKShapeNode(circleOfRadius: 6)
        ear.fillColor = SKColor(red: 0.95, green: 0.65, blue: 0.75, alpha: 1)
        ear.strokeColor = SKColor(red: 0.6, green: 0.3, blue: 0.45, alpha: 1)
        ear.position = CGPoint(x: 8, y: 14)
        root.addChild(ear)
        let ear2 = ear.copy() as! SKShapeNode
        ear2.position = CGPoint(x: -8, y: 14)
        root.addChild(ear2)

        let eye = SKShapeNode(circleOfRadius: 3)
        eye.fillColor = SKColor(red: 0.1, green: 0.08, blue: 0.12, alpha: 1)
        eye.position = CGPoint(x: 6, y: 2)
        root.addChild(eye)

        root.physicsBody = {
            let b = SKPhysicsBody(circleOfRadius: WorldConfig.mouseRadius)
            b.isDynamic = false
            b.affectedByGravity = false
            b.categoryBitMask = 2
            b.collisionBitMask = 0
            return b
        }()
        return root
    }

    static func makeCastle(tint: SKColor, scale: CGFloat = 1) -> SKNode {
        let root = SKNode()
        root.setScale(scale)
        let base = SKShapeNode(rectOf: CGSize(width: 90, height: 70), cornerRadius: 6)
        base.fillColor = tint
        base.strokeColor = SKColor(white: 0.2, alpha: 0.8)
        base.lineWidth = 2
        root.addChild(base)
        let roof = SKShapeNode(path: {
            let p = CGMutablePath()
            p.move(to: CGPoint(x: -52, y: 30))
            p.addLine(to: CGPoint(x: 0, y: 64))
            p.addLine(to: CGPoint(x: 52, y: 30))
            p.closeSubpath()
            return p
        }())
        roof.fillColor = SKColor(red: tint.redComponent * 0.85, green: tint.greenComponent * 0.85, blue: tint.blueComponent * 0.85, alpha: 1)
        roof.strokeColor = SKColor(white: 0.15, alpha: 1)
        root.addChild(roof)

        for i in -1...1 {
            let t = SKShapeNode(rectOf: CGSize(width: 16, height: 22), cornerRadius: 2)
            t.fillColor = SKColor(white: 0.25, alpha: 0.65)
            t.strokeColor = .clear
            t.position = CGPoint(x: CGFloat(i) * 26, y: -6)
            root.addChild(t)
        }
        return root
    }

    static func makeDragonTiny() -> SKNode {
        let root = SKNode()
        let belly = SKShapeNode(ellipseOf: CGSize(width: 70, height: 48))
        belly.fillColor = SKColor(red: 0.85, green: 0.28, blue: 0.12, alpha: 1)
        belly.strokeColor = SKColor(red: 0.45, green: 0.1, blue: 0.05, alpha: 1)
        belly.lineWidth = 3
        root.addChild(belly)

        let wingL = SKShapeNode(path: {
            let p = CGMutablePath()
            p.move(to: CGPoint(x: -20, y: 5))
            p.addQuadCurve(to: CGPoint(x: -60, y: 35), control: CGPoint(x: -55, y: 0))
            p.addQuadCurve(to: CGPoint(x: -20, y: 5), control: CGPoint(x: -35, y: 18))
            p.closeSubpath()
            return p
        }())
        wingL.fillColor = SKColor(red: 0.55, green: 0.12, blue: 0.08, alpha: 1)
        wingL.strokeColor = SKColor(red: 0.2, green: 0.05, blue: 0.02, alpha: 0.8)
        wingL.lineWidth = 2
        root.addChild(wingL)

        let wingR = wingL.copy() as! SKShapeNode
        wingR.xScale = -1
        root.addChild(wingR)

        let glow = SKShapeNode(circleOfRadius: 16)
        glow.fillColor = SKColor(red: 1, green: 0.55, blue: 0.15, alpha: 0.65)
        glow.strokeColor = .clear
        glow.position = CGPoint(x: 28, y: -2)
        glow.zPosition = -1
        root.addChild(glow)
        let fl = SKAction.sequence([SKAction.fadeAlpha(to: 0.35, duration: 0.4), SKAction.fadeAlpha(to: 0.9, duration: 0.45)])
        glow.run(SKAction.repeatForever(fl))

        return root
    }
}

private extension SKColor {
    var redComponent: CGFloat {
        var r: CGFloat = 0
        getRed(&r, green: nil, blue: nil, alpha: nil)
        return r
    }
    var greenComponent: CGFloat {
        var g: CGFloat = 0
        getRed(nil, green: &g, blue: nil, alpha: nil)
        return g
    }
    var blueComponent: CGFloat {
        var b: CGFloat = 0
        getRed(nil, green: nil, blue: &b, alpha: nil)
        return b
    }
}
