//
//  AdventureLogic.swift
//  MyAdventure_RSprojectMod5
//
//  Created by Ryan Smith on 2/3/26.
//

import Foundation

struct AdventureLogic {

    private var currentId: String = "start"

    private let nodes: [String: StoryNode] = [

        // Layer 1
        "start": StoryNode(
            id: "start",
            text: "You’re the GM. First pick: offense or defense?",
            choices: [
                Choice(title: "Draft a QB", nextId: "qbPick"),
                Choice(title: "Draft an elite pass rusher", nextId: "edgePick")
            ],
            isEnding: false,
            isSuccess: false
        ),

        // Layer 2
        "qbPick": StoryNode(
            id: "qbPick",
            text: "Your QB struggles early. What do you do?",
            choices: [
                Choice(title: "Hire a veteran QB coach", nextId: "coachWin"),
                Choice(title: "Bench him immediately", nextId: "benchLose")
            ],
            isEnding: false,
            isSuccess: false
        ),

        "edgePick": StoryNode(
            id: "edgePick",
            text: "Defense is nasty, but offense can’t score. Next move?",
            choices: [
                Choice(title: "Trade for a WR1", nextId: "wrWin"),
                Choice(title: "Ignore offense and hope", nextId: "hopeLose")
            ],
            isEnding: false,
            isSuccess: false
        ),

        // Layer 3 (endings)
        "coachWin": StoryNode(
            id: "coachWin",
            text: "Great development! Your QB improves and you win a playoff game. SUCCESS 🏈✅",
            choices: [],
            isEnding: true,
            isSuccess: true
        ),

        "benchLose": StoryNode(
            id: "benchLose",
            text: "Locker room falls apart. You finish 4–13. FAIL ❌",
            choices: [],
            isEnding: true,
            isSuccess: false
        ),

        "wrWin": StoryNode(
            id: "wrWin",
            text: "The WR unlocks your offense. You make the playoffs. SUCCESS 🏈🔥",
            choices: [],
            isEnding: true,
            isSuccess: true
        ),

        "hopeLose": StoryNode(
            id: "hopeLose",
            text: "Defense gets exhausted. You miss the playoffs. FAIL 😬",
            choices: [],
            isEnding: true,
            isSuccess: false
        )
    ]

    // Getters (ViewController reads these)
    func getStoryText() -> String { nodes[currentId]!.text }
    func getChoiceCount() -> Int { nodes[currentId]!.choices.count }
    func getChoiceTitle(_ index: Int) -> String { nodes[currentId]!.choices[index].title }
    func isEnding() -> Bool { nodes[currentId]!.isEnding }
    func isSuccessEnding() -> Bool { nodes[currentId]!.isSuccess }

    // State changes (ViewController triggers these)
    mutating func choose(_ index: Int) {
        let choices = nodes[currentId]!.choices
        guard index >= 0, index < choices.count else { return }
        currentId = choices[index].nextId
    }

    mutating func restart() {
        currentId = "start"
    }
}
