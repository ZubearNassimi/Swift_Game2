//import SwiftUI
//
//struct ContentView: View {
//    
//    @EnvironmentObject var dbHelper : DBHelper
//    
//    
//    @State private var user : String = "Zubear Nassimi"
//    @State private var tfGuessedNumber : String = ""
//    @State private var correctNumber : Int = Int.random(in: 1 ..< 26)
//    @State private var guessCount : Int = 0
//    @State private var showCorrectGuessAlert = false
//    @State private var showWrongGuessAlert = false
//    @State private var showWrongEntryAlert = false
//    @State private var showNoScoreListAlert = false
//    @State private var showPlayAgainAlert = false
//    @State private var navigateToDetails: Bool = false
// 
//    private var guessedNumber : Int {
//        return Int(self.tfGuessedNumber) ?? 0
//    }
//    
//    var body: some View {
//        NavigationStack{
//            VStack {
//                Text("Guessing Game")
//                    .font(.largeTitle)
//                    .foregroundColor(.blue)
//                    .bold()
//                Form{
//                    Section(header: Text("Enter a number between 1 and 25?")){
//                        //number of cups
//                        TextField("Enter here ", text: self.$tfGuessedNumber)
//                            .keyboardType(.numberPad)
//                            .font(.title2)
//                            .padding()
//                            .overlay{
//                                RoundedRectangle(cornerRadius: 10)
//                                    .stroke(Color.blue, lineWidth: 2)
//                            }//overlay
//                    }//section for textfield
//                    
//  
//                    Section(header: Text("Do you think you are right?")){
//                        HStack{
//                            Spacer()
//                            Button{
//                                
//                                if(self.guessedNumber > 0 && self.guessedNumber < 26 && self.guessCount < 6){
//                                    self.addScore()
//                                    guessCount+=1
//                                    if(self.guessedNumber == self.correctNumber){
//                                        showCorrectGuessAlert = true
//                                    }else{
//                                        showWrongGuessAlert = true
//                                    }
//                                }else{
//                                    showPlayAgainAlert = true
//                                }
//                            }label: {
//                                Text("Check Answer")
//                                    .font(.title2)
//                            }//button
//                            .buttonStyle(.borderedProminent)
//                            .alert("Congrats! You Guessed Correctly", isPresented: $showCorrectGuessAlert){
//                                Button("OK", role: .cancel) {}
//                            }
//                            .alert("That is not the number try again", isPresented: $showWrongGuessAlert){
//                                Button("OK", role: .cancel) {}
//                            }
//                            .alert("Invalid entry", isPresented: $showWrongEntryAlert){
//                                Button("OK", role: .cancel) {}
//                            }
//                            .alert("Game Over", isPresented: $showPlayAgainAlert){
//                                Button("OK", role: .cancel) {}
//                            }
//                            Spacer()
//                        }//HStack
//                    }//Section for button
//                    
//                    
//                    Section(header: Text("View All Game Scores")){
//                        HStack{
//                            Spacer()
//                            Button(action: {
//                                if self.dbHelper.scoreList.isEmpty {
//                                    showNoScoreListAlert = true
//                                } else {
//                                    navigateToDetails = true
//                                }
//                            }) {
//                                Text("View")
//                                    .font(.title2)
//                            }//label
//                            .navigationDestination(isPresented: $navigateToDetails, destination: {
//                                GameDetailsView().environmentObject(self.dbHelper)
//                            })
//                            .buttonStyle(.borderedProminent)
//                            .alert("No Scores to display", isPresented: $showNoScoreListAlert){
//                                Button("OK", role: .cancel) {}
//                            }//alert
//                            // Create a hidden NavigationLink that triggers based on navigateToDetails
//                            Spacer()
//                        }//HStack
//                    }//Section for button
//                }//Form
//            }//VStack
//            .padding()
//        }//navigation Stack
//    }//Body
//    
//    private func addScore(){
//        
//        //save to DB
//        self.dbHelper.insertScore(user: self.user, correctNumber: self.correctNumber, guessedNumber: self.guessedNumber, guessCount: self.guessCount)
//    }//function
//
//    
//}//Struct
//
//#Preview {
//    ContentView().environmentObject((DBHelper)
//        .getInstance())
//}//preview
