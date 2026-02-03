//
//  StoryNode.swift
//  MyAdventure_RSprojectMod5
//
//  Created by Ryan Smith on 2/3/26.
//

import Foundation

struct Choice {
    let title: String
    let nextId: String
}

struct StoryNode {
    let id: String
    let text: String
    let choices: [Choice]
    let isEnding: Bool
    let isSuccess: Bool
}
