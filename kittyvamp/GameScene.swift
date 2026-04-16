//
//  GameScene.swift
//  kittyvamp
//

import SpriteKit

final class GameScene: SKScene {

    private var lastUpdate: TimeInterval = 0

    private let worldNode = SKNode()
    private var playerNode: SKNode!
    private var playerPos = CGPoint(x: 220, y: 180)
    private var facingAngle: CGFloat = 0

    private var controls: VirtualControls!
    private var hudKnob: SKShapeNode!
    private var hudJoystickBase: SKShapeNode!

    private var hpFill: SKShapeNode!
    private var hpBg: SKShapeNode!
    private var playerHP: CGFloat = WorldConfig.playerMaxHP

    private var dashTimeLeft: TimeInterval = 0
    private var dashCooldownLeft: TimeInterval = 0
    private var attackCooldownLeft: TimeInterval = 0
    private var invulnLeft: TimeInterval = 0

    private var mice: [MouseEnemy] = []

    private var titleLabel: SKLabelNode!

    override func didMove(to view: SKView) {
        anchorPoint = CGPoint(x: 0.5, y: 0.5)
        backgroundColor = SKColor(red: 0.18, green: 0.42, blue: 0.62, alpha: 1)

        controls = VirtualControls(sceneSize: size)

        let waterSize = CGSize(width: WorldConfig.islandRadius * 3.2, height: WorldConfig.islandRadius * 3.2)
        let water = IslandVisuals.makeWaterBackdrop(size: waterSize)
        worldNode.addChild(water)

        worldNode.addChild(IslandVisuals.buildLandLayers(radius: WorldConfig.islandRadius))
        worldNode.addChild(IslandVisuals.buildTrails(radius: WorldConfig.islandRadius))

        placeCastles()
        placeDragon()

        playerNode = EntityNodes.makePlayer()
        playerNode.position = playerPos
        playerNode.zPosition = 50
        worldNode.addChild(playerNode)

        spawnMice(count: 22)
        addChild(worldNode)

        buildHUD()
        updateHUDPositions()

        titleLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
        titleLabel.fontSize = 18
        titleLabel.fontColor = SKColor(white: 1, alpha: 0.88)
        titleLabel.position = CGPoint(x: 0, y: size.height / 2 - 54)
        titleLabel.text = "KittyVamp — остров трёх биомов"
        titleLabel.zPosition = 500
        addChild(titleLabel)
    }

    override func didChangeSize(_ oldSize: CGSize) {
        super.didChangeSize(oldSize)
        controls = VirtualControls(sceneSize: size)
        titleLabel?.position = CGPoint(x: 0, y: size.height / 2 - 54)
        updateHUDPositions()
    }

    private func placeCastles() {
        func placeCastle(_ p: CGPoint, title: String, tint: SKColor) {
            let c = EntityNodes.makeCastle(tint: tint, scale: 1.05)
            c.position = p
            c.zPosition = 10
            worldNode.addChild(c)
            let lbl = SKLabelNode(fontNamed: "AvenirNext-DemiBold")
            lbl.text = title
            lbl.fontSize = 16
            lbl.fontColor = SKColor(white: 0.08, alpha: 0.92)
            lbl.position = CGPoint(x: 0, y: 78)
            c.addChild(lbl)
        }
        placeCastle(WorldConfig.castleVampire, title: "Замок барона-кота", tint: SKColor(red: 0.42, green: 0.2, blue: 0.28, alpha: 1))
        placeCastle(WorldConfig.castleRatKing, title: "Крысиный король", tint: SKColor(red: 0.55, green: 0.45, blue: 0.38, alpha: 1))
        placeCastle(WorldConfig.castleDogDuke, title: "Герцог-собачка", tint: SKColor(red: 0.38, green: 0.42, blue: 0.62, alpha: 1))
        placeCastle(WorldConfig.castleCats, title: "Кошачий дворец", tint: SKColor(red: 0.48, green: 0.52, blue: 0.4, alpha: 1))
    }

    private func placeDragon() {
        let d = EntityNodes.makeDragonTiny()
        d.position = WorldConfig.dragonIslandCenter
        d.zPosition = 55
        worldNode.addChild(d)
        let ring = SKLabelNode(fontNamed: "AvenirNext-Italic")
        ring.text = "Огненный дракон"
        ring.fontSize = 14
        ring.fontColor = SKColor(red: 1, green: 0.92, blue: 0.75, alpha: 0.95)
        ring.position = CGPoint(x: 0, y: 58)
        d.addChild(ring)
    }

    private func spawnMice(count: Int) {
        var i = 0
        var guardLimit = 0
        while i < count && guardLimit < count * 80 {
            guardLimit += 1
            let a = CGFloat.random(in: 0..<(2 * .pi))
            let r = CGFloat.random(in: 220..<(WorldConfig.islandRadius - 120))
            let p = CGPoint(x: cos(a) * r, y: sin(a) * r)
            guard WorldConfig.isLand(at: p) else { continue }
            guard p.distance(to: playerPos) > 200 else { continue }

            let m = EntityNodes.makeMouse()
            m.position = p
            m.zPosition = 45
            worldNode.addChild(m)
            mice.append(MouseEnemy(node: m, hp: WorldConfig.mouseMaxHP))
            i += 1
        }
    }

    private func buildHUD() {
        let base = SKShapeNode(circleOfRadius: 70)
        base.fillColor = SKColor(white: 0.08, alpha: 0.35)
        base.strokeColor = SKColor(white: 1, alpha: 0.2)
        base.lineWidth = 3
        base.zPosition = 1000
        hudJoystickBase = base
        addChild(base)

        let knob = SKShapeNode(circleOfRadius: 28)
        knob.fillColor = SKColor(white: 1, alpha: 0.92)
        knob.strokeColor = SKColor(white: 0.2, alpha: 0.35)
        knob.lineWidth = 2
        knob.zPosition = 1001
        hudKnob = knob
        addChild(knob)

        func makeButtonLabel(_ text: String) -> SKShapeNode {
            let b = SKShapeNode(circleOfRadius: controls.buttonRadius)
            b.fillColor = SKColor(white: 0.1, alpha: 0.45)
            b.strokeColor = SKColor(white: 1, alpha: 0.28)
            b.lineWidth = 3
            b.zPosition = 1000
            let t = SKLabelNode(fontNamed: "AvenirNext-Heavy")
            t.text = text
            t.verticalAlignmentMode = .center
            t.horizontalAlignmentMode = .center
            t.fontSize = 22
            t.fontColor = .white
            b.addChild(t)
            return b
        }

        let atk = makeButtonLabel("⚔︎")
        atk.name = "btnAttack"
        addChild(atk)

        let dash = makeButtonLabel("💨")
        dash.name = "btnDash"
        addChild(dash)

        hpBg = SKShapeNode(rectOf: CGSize(width: 204, height: 18), cornerRadius: 6)
        hpBg.fillColor = SKColor(white: 0, alpha: 0.25)
        hpBg.strokeColor = SKColor(white: 1, alpha: 0.2)
        hpBg.lineWidth = 2
        hpBg.zPosition = 999
        addChild(hpBg)

        hpFill = SKShapeNode(rectOf: CGSize(width: 198, height: 12), cornerRadius: 4)
        hpFill.fillColor = SKColor(red: 0.75, green: 0.18, blue: 0.22, alpha: 1)
        hpFill.strokeColor = SKColor(white: 1, alpha: 0.2)
        hpFill.lineWidth = 1
        hpFill.zPosition = 1000
        hpBg.addChild(hpFill)

        let hpText = SKLabelNode(fontNamed: "AvenirNext-Regular")
        hpText.text = "HP"
        hpText.fontSize = 12
        hpText.fontColor = SKColor(white: 1, alpha: 0.75)
        hpText.position = CGPoint(x: -130, y: 0)
        hpText.horizontalAlignmentMode = .right
        hpText.verticalAlignmentMode = .center
        hpBg.addChild(hpText)
    }

    private func updateHUDPositions() {
        guard controls != nil else { return }
        hudJoystickBase?.position = controls.joystickCenter
        hudKnob?.position = CGPoint(
            x: controls.joystickCenter.x + controls.moveVector.dx,
            y: controls.joystickCenter.y + controls.moveVector.dy
        )
        hpBg?.position = CGPoint(x: 34, y: size.height / 2 - 44)

        if let atk = childNode(withName: "btnAttack") {
            atk.position = controls.attackButtonCenter
        }
        if let d = childNode(withName: "btnDash") {
            d.position = controls.dashButtonCenter
        }
    }

    // MARK: - Touch

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        controls.touchesBegan(touches, in: self)
    }

    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        controls.touchesMoved(touches, in: self)
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        controls.touchesEnded(touches, in: self)
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        controls.touchesCancelled(touches, in: self)
    }

    // MARK: - Update

    override func update(_ currentTime: TimeInterval) {
        if lastUpdate == 0 { lastUpdate = currentTime }
        let dt = currentTime - lastUpdate
        lastUpdate = currentTime

        if dt <= 0 || dt > 0.2 { return }

        dashCooldownLeft = max(0, dashCooldownLeft - dt)
        attackCooldownLeft = max(0, attackCooldownLeft - dt)
        invulnLeft = max(0, invulnLeft - dt)

        let move = controls.moveVector
        let mag = hypot(move.dx, move.dy)
        if mag > 2 {
            facingAngle = atan2(move.dy, move.dx)
        }

        var vel = CGVector.zero
        if dashTimeLeft > 0 {
            dashTimeLeft -= dt
            let c = cos(facingAngle)
            let s = sin(facingAngle)
            vel = CGVector(dx: c * WorldConfig.dashSpeed, dy: s * WorldConfig.dashSpeed)
            invulnLeft = max(invulnLeft, 0.06)
        } else {
            if mag > 1 {
                let nx = move.dx / mag
                let ny = move.dy / mag
                vel = CGVector(dx: nx * WorldConfig.moveSpeed, dy: ny * WorldConfig.moveSpeed)
            }
        }

        if controls.dashPending && dashTimeLeft <= 0 && dashCooldownLeft <= 0 {
            if mag > 8 { facingAngle = atan2(move.dy, move.dx) }
            dashTimeLeft = WorldConfig.dashDuration
            dashCooldownLeft = WorldConfig.dashCooldown
            invulnLeft = WorldConfig.dashDuration
            controls.dashPending = false
        } else if controls.dashPending {
            controls.dashPending = false
        }

        if dashTimeLeft > 0 && mag > 8 {
            facingAngle = atan2(move.dy, move.dx)
        }

        var next = CGPoint(x: playerPos.x + vel.dx * CGFloat(dt), y: playerPos.y + vel.dy * CGFloat(dt))
        if !WorldConfig.isLand(at: next) {
            let slip = CGPoint(x: playerPos.x + vel.dx * CGFloat(dt) * 0.2, y: playerPos.y + vel.dy * CGFloat(dt) * 0.2)
            next = WorldConfig.isLand(at: slip) ? slip : playerPos
        }
        playerPos = next

        playerNode.position = playerPos
        playerNode.zRotation = facingAngle - .pi / 2

        if controls.attackPending && attackCooldownLeft <= 0 {
            performClawAttack()
            attackCooldownLeft = WorldConfig.attackCooldown
            controls.attackPending = false
        } else if controls.attackPending {
            controls.attackPending = false
        }

        updateMice(dt: dt)
        worldNode.position = CGPoint(x: -playerPos.x, y: -playerPos.y)

        updateHUDPositions()
        refreshHpBar()

        if playerHP <= 0 {
            playerHP = WorldConfig.playerMaxHP
            playerPos = CGPoint(x: 220, y: 180)
            playerNode.position = playerPos
        }
    }

    private func refreshHpBar() {
        guard let f = hpFill else { return }
        let t = max(0, min(1, playerHP / WorldConfig.playerMaxHP))
        f.xScale = CGFloat(t)
        f.alpha = invulnLeft > 0 ? 0.55 : 1
    }

    private func performClawAttack() {
        flashClawFX()
        var idxToRemove: [Int] = []
        for i in mice.indices {
            let m = mice[i]
            guard m.hp > 0 else { continue }
            let tp = m.node.position
            if coneHit(player: playerPos, facing: facingAngle, target: tp) {
                m.hp -= WorldConfig.clawDamage
                blink(node: m.node)
                if m.hp <= 0 {
                    m.node.run(SKAction.sequence([SKAction.fadeOut(withDuration: 0.12), SKAction.removeFromParent()]))
                    idxToRemove.append(i)
                }
            }
        }
        for i in idxToRemove.reversed() {
            mice.remove(at: i)
        }
    }

    private func coneHit(player: CGPoint, facing: CGFloat, target: CGPoint) -> Bool {
        let dx = target.x - player.x
        let dy = target.y - player.y
        let dist = hypot(dx, dy)
        guard dist < WorldConfig.attackReach + WorldConfig.mouseRadius else { return false }
        let ta = atan2(dy, dx)
        var da = ta - facing
        while da > .pi { da -= 2 * .pi }
        while da < -.pi { da += 2 * .pi }
        return abs(da) < WorldConfig.attackArc / 2
    }

    private func flashClawFX() {
        let arc = SKShapeNode(path: {
            let r = WorldConfig.attackReach
            let p = CGMutablePath()
            let start = facingAngle - WorldConfig.attackArc / 2
            let end = facingAngle + WorldConfig.attackArc / 2
            p.move(to: .zero)
            p.addArc(center: .zero, radius: r, startAngle: start, endAngle: end, clockwise: true)
            p.closeSubpath()
            return p
        }())
        arc.fillColor = SKColor(red: 1, green: 0.92, blue: 0.45, alpha: 0.35)
        arc.strokeColor = SKColor(white: 1, alpha: 0.55)
        arc.lineWidth = 2
        arc.zPosition = 60
        arc.position = playerPos
        arc.zRotation = 0
        worldNode.addChild(arc)
        arc.run(SKAction.sequence([SKAction.fadeOut(withDuration: 0.1), SKAction.removeFromParent()]))
    }

    private func blink(node: SKNode) {
        let flash = SKAction.sequence([
            SKAction.customAction(withDuration: 0.06) { n, _ in n.alpha = 0.4 },
            SKAction.customAction(withDuration: 0.06) { n, _ in n.alpha = 1 }
        ])
        node.run(flash)
    }

    private func updateMice(dt: TimeInterval) {
        let inv = invulnLeft > 0
        for m in mice where m.hp > 0 {
            let p = m.node.position
            let dx = playerPos.x - p.x
            let dy = playerPos.y - p.y
            let d = hypot(dx, dy)
            m.hurtPlayerCooldown = max(0, m.hurtPlayerCooldown - dt)
            if d > 8 && d < 900 {
                let sp: CGFloat = 165
                let nx = dx / d * sp * CGFloat(dt)
                let ny = dy / d * sp * CGFloat(dt)
                let np = CGPoint(x: p.x + nx, y: p.y + ny)
                if WorldConfig.isLand(at: np) {
                    m.node.position = np
                    let face = atan2(dy, dx)
                    m.node.zRotation = face - .pi / 2
                }
            }
            if d < WorldConfig.playerRadius + WorldConfig.mouseRadius - 4 && !inv && m.hurtPlayerCooldown <= 0 {
                playerHP -= WorldConfig.mouseDamage
                m.hurtPlayerCooldown = 0.65
                blink(node: playerNode)
            }
        }
    }
}

private extension CGPoint {
    func distance(to o: CGPoint) -> CGFloat {
        hypot(x - o.x, y - o.y)
    }
}
