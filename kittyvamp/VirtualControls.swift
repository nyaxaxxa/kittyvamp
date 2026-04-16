//
//  VirtualControls.swift
//  kittyvamp
//

import CoreGraphics
import SpriteKit

/// Виртуальный стик + две кнопки (атака / рывок). Координаты в системе сцены (anchor 0.5,0.5).
final class VirtualControls {

    let joystickMax: CGFloat = 56
    private(set) var moveVector = CGVector.zero

    let joystickCenter: CGPoint
    let attackButtonCenter: CGPoint
    let dashButtonCenter: CGPoint
    let buttonRadius: CGFloat = 44

    /// События «тап по кнопке» — сбрасывайте в `GameScene.update` после обработки.
    var attackPending = false
    var dashPending = false

    private var joystickTouch: UITouch?
    private var attackTouch: UITouch?
    private var dashTouch: UITouch?

    init(sceneSize: CGSize) {
        let w = sceneSize.width
        let h = sceneSize.height
        joystickCenter = CGPoint(x: -w / 2 + 130, y: -h / 2 + 150)
        attackButtonCenter = CGPoint(x: w / 2 - 130, y: -h / 2 + 150)
        dashButtonCenter = CGPoint(x: w / 2 - 130, y: -h / 2 + 300)
    }

    func touchesBegan(_ touches: Set<UITouch>, in scene: SKScene) {
        for touch in touches {
            let p = touch.location(in: scene)
            if p.distance(to: joystickCenter) < 110 && joystickTouch == nil {
                joystickTouch = touch
                updateJoystick(with: touch, in: scene)
                continue
            }
            if p.distance(to: attackButtonCenter) < buttonRadius + 24 && attackTouch == nil {
                attackTouch = touch
                attackPending = true
            }
            if p.distance(to: dashButtonCenter) < buttonRadius + 24 && dashTouch == nil {
                dashTouch = touch
                dashPending = true
            }
        }
    }

    func touchesMoved(_ touches: Set<UITouch>, in scene: SKScene) {
        if let t = joystickTouch, touches.contains(t) {
            updateJoystick(with: t, in: scene)
        }
    }

    func touchesEnded(_ touches: Set<UITouch>, in scene: SKScene) {
        for touch in touches {
            if touch == joystickTouch {
                joystickTouch = nil
                moveVector = .zero
            }
            if touch == attackTouch { attackTouch = nil }
            if touch == dashTouch { dashTouch = nil }
        }
    }

    func touchesCancelled(_ touches: Set<UITouch>, in scene: SKScene) {
        touchesEnded(touches, in: scene)
    }

    private func updateJoystick(with touch: UITouch, in scene: SKScene) {
        let p = touch.location(in: scene)
        var v = CGVector(dx: p.x - joystickCenter.x, dy: p.y - joystickCenter.y)
        let len = hypot(v.dx, v.dy)
        if len > joystickMax && len > 0 {
            v.dx *= joystickMax / len
            v.dy *= joystickMax / len
        }
        moveVector = v
    }

}

private extension CGPoint {
    func distance(to other: CGPoint) -> CGFloat {
        hypot(x - other.x, y - other.y)
    }
}
