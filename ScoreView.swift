//
//  ScoreView.swift
//  Zubear_Practice
//
//  Created by Zubear Nassimi on 2023-10-18.
//

import SwiftUI

struct ScoreView: View {
    @EnvironmentObject var dbHelper: DBHelper
    @State private var filter: GameResultFilter = .all
    private enum GameResultFilter {
        case all, won, lost
    }

    var body: some View {
        VStack {
            Picker("Filter", selection: $filter) {
                Text("All").tag(GameResultFilter.all)
                Text("Won").tag(GameResultFilter.won)
                Text("Lost").tag(GameResultFilter.lost)
            }
            .pickerStyle(SegmentedPickerStyle())
            .padding()

            List(filteredResults(), id: \.id) { result in
                VStack(alignment: .leading) {
                    Text("Username: \(result.username ?? "")")
                    Text("Correct Number: \(result.correctNumber)")
                    Text("Guesses Used: \(result.numberOfGuesses)")
                    Text("Result: \(result.result ? "Won" : "Lost")")
                }
            }
        }
        .onAppear {
            dbHelper.retrieveAllGameResults()
        }
    }

    func filteredResults() -> [GameResult] {
        switch filter {
        case .all:
            return dbHelper.gameResultsList
        case .won:
            return dbHelper.gameResultsList.filter { $0.result }
        case .lost:
            return dbHelper.gameResultsList.filter { !$0.result }
        }
    }
}




#Preview {
    ScoreView().environmentObject((DBHelper)
        .getInstance())
}
