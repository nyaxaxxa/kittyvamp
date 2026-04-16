//
//  MouseEnemy.swift
//  kittyvamp
//

import SpriteKit

final class MouseEnemy {
    let node: SKNode
    var hp: CGFloat
    var hurtPlayerCooldown: TimeInterval = 0

    init(node: SKNode, hp: CGFloat) {
        self.node = node
        self.hp = hp
    }
}
