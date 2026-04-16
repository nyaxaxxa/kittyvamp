//
//  GameViewController.swift
//  kittyvamp
//

import UIKit
import SpriteKit

class GameViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        presentGameSceneIfNeeded()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        presentGameSceneIfNeeded()
    }

    private func presentGameSceneIfNeeded() {
        guard let skView = view as? SKView else { return }
        let size = skView.bounds.size
        guard size.width > 1, size.height > 1 else { return }
        if let existing = skView.scene as? GameScene {
            existing.size = size
            return
        }
        let scene = GameScene(size: size)
        scene.scaleMode = .aspectFill
        skView.presentScene(scene)
        skView.ignoresSiblingOrder = true
        skView.showsFPS = true
        skView.showsNodeCount = true
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        if UIDevice.current.userInterfaceIdiom == .phone {
            return .allButUpsideDown
        } else {
            return .all
        }
    }

    override var prefersStatusBarHidden: Bool {
        return true
    }
}
