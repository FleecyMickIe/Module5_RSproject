//
//  ViewController.swift
//  Module5_RSproject
//
//  Created by Ryan Smith on 2/3/26.
//

import UIKit

final class ViewController: UIViewController {

    @IBOutlet private weak var titleLabel: UILabel!
    @IBOutlet private weak var storyLabel: UILabel!
    @IBOutlet private weak var choiceButton1: UIButton!
    @IBOutlet private weak var choiceButton2: UIButton!
   
    @IBOutlet private weak var restartButton: UIButton!

    private var logic = AdventureLogic()

    override func viewDidLoad() {
        super.viewDidLoad()

        choiceButton1.tag = 0
        choiceButton2.tag = 1
        

        updateUI()
    }

    private func updateUI() {
        storyLabel.text = logic.getStoryText()

        let buttons = [choiceButton1, choiceButton2]
        let count = logic.getChoiceCount()

        for (i, b) in buttons.enumerated() {
            if i < count {
                b?.isHidden = false
                b?.setTitle(logic.getChoiceTitle(i), for: .normal)
            } else {
                b?.isHidden = true
            }
        }

        restartButton.isHidden = !logic.isEnding()
        if logic.isEnding() {
            restartButton.setTitle(logic.isSuccessEnding() ? "Restart (Success)" : "Restart (Try Again)", for: .normal)
        } else {
            restartButton.setTitle("Restart", for: .normal)
        }
    }

    @IBAction private func choiceTapped(_ sender: UIButton) {
        logic.choose(sender.tag)
        updateUI()
    }

    @IBAction private func restartTapped(_ sender: UIButton) {
        logic.restart()
        updateUI()
    }
}


