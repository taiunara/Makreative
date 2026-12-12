//
//  MakeupManager.swift
//  Makreativy
//
//  Created by Tainara Nascimento on 09/12/26.
//

import SwiftUI

struct MakeupManager {

    let skinOptions = [
        "Manequim01",
        "Manequim02",
        "Manequim03",
        "Manequim04",
        "Manequim05",
        "Manequim06",
        "Manequim07"
    ]

    let eyeOptions = [
        "Eye01",
        "Eye02",
        "Eye03",
        "Eye04",
        "Eye05",
        "Eye06"
    ]

    let blushOptions = [
        "Blush01",
        "Blush02",
        "Blush03",
        "Blush04",
        "Blush05",
        "Blush06",
        "Blush07"
    ]

    let lipOptions = [
        "Lip01",
        "Lip02",
        "Lip03",
        "Lip04",
        "Lip05",
        "Lip06",
        "Lip07",
    ]

    func randomEye() -> String {
        return eyeOptions.randomElement() ?? ""
    }

    func randomBlush() -> String {
        return blushOptions.randomElement() ?? ""
    }

    func randomLip() -> String {
        return lipOptions.randomElement() ?? ""
    }
}
