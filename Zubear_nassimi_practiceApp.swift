//
//  Zubear_nassimi_practiceApp.swift
//  Zubear_nassimi_practice
//
//  Created by Zubear Nassimi on 2023-10-16.
//

import SwiftUI

@main
struct Zubear_nassimi_practiceApp: App {
    let dbHelper = DBHelper.getInstance()

    var body: some Scene {
        WindowGroup {
            GameView().environmentObject(self.dbHelper)
        }
    }
}
