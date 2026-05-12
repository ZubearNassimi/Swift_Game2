////
////  GameDetailsView.swift
////  Zubear_nassimi_practice
////
////  Created by Zubear Nassimi on 2023-10-16.
////
//
//import SwiftUI
//
//struct GameDetailsView: View {
//    
//    @EnvironmentObject var dbHelper : DBHelper
//        
//    var body: some View {
////        NavigationStack{
//            VStack{
//                List{
//                    ForEach(self.dbHelper.scoreList.enumerated().map({$0}),
//                            id : \.element.self){ index, score in
////                        }label:{
//                            HStack{
//                                Text(score.user ?? "NA")
//                                        .bold()
//                                Text("(\(score.guessCount))")
//                            }//Hstack
//                    }//ForEach
////                    .onDelete(perform: { indexSet in
////              
////                        for index in indexSet{
////                            //perform the change in DB
////                            self.dbHelper.deleteOrder(indexToDelete : index)
////                        }
////                    })//onDelete
//                }//list
//            }//VStack
//            .onAppear{
//                self.dbHelper.retrieveAllScores()
//            }//onAppear
////        }//navigation Stack
//    }//body
//}//struct
//
//#Preview {
//    GameDetailsView().environmentObject((DBHelper)
//        .getInstance())
//}//preview
//
