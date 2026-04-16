//
//  WorldConfig.swift
//  kittyvamp
//

import CoreGraphics
import SpriteKit

enum WorldConfig {
    /// Мир в мировых координатах (остров окружён водой).
    static let islandRadius: CGFloat = 1500
    static let dragonIslandCenter = CGPoint(x: 1280, y: 40)
    static let dragonIslandRadius: CGFloat = 110
    /// Узкий перешей / мост к острову дракона (кот не плавает — суша только здесь).
    static let bridgeRect = CGRect(x: 1120, y: -55, width: 320, height: 110)

    static let playerRadius: CGFloat = 28
    static let mouseRadius: CGFloat = 22

    static let moveSpeed: CGFloat = 320
    static let dashSpeed: CGFloat = 980
    static let dashDuration: TimeInterval = 0.22
    static let dashCooldown: TimeInterval = 1.35
    static let attackCooldown: TimeInterval = 0.42
    static let attackReach: CGFloat = 95
    static let attackArc: CGFloat = .pi * 0.85

    static let playerMaxHP: CGFloat = 100
    static let clawDamage: CGFloat = 34
    static let mouseDamage: CGFloat = 12
    static let mouseMaxHP: CGFloat = 40

    /// Позиции замков (названия — лор).
    static let castleVampire = CGPoint.zero
    static let castleRatKing = CGPoint(x: -820, y: 980)
    static let castleDogDuke = CGPoint(x: 1050, y: -860)
    static let castleCats = CGPoint(x: -200, y: -1180)

    static func isLand(at p: CGPoint) -> Bool {
        let main = hypot(p.x, p.y) <= islandRadius
        let dragonPatch = hypot(p.x - dragonIslandCenter.x, p.y - dragonIslandCenter.y) <= dragonIslandRadius
        let bridge = bridgeRect.contains(p)
        return main || dragonPatch || bridge
    }

    /// Угол в радианах от +X; три 120° сектора под разные палитры.
    static func biomeIndex(at p: CGPoint) -> Int {
        guard isLand(at: p) else { return -1 }
        var a = atan2(p.y, p.x)
        if a < 0 { a += 2 * .pi }
        let sector = Int((a / (2 * .pi / 3.0)).rounded(.down))
        return min(2, max(0, sector))
    }
}
