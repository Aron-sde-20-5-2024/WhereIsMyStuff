import SwiftUI

struct ContentView: View {
    @State private var showSheet = false
    @State private var showAlert = false
    @State private var isFormValid = false
    @State var nameOfTheStuff: String = ""
    @State private var description: String = ""
    @State private var errMsg: String = ""
    @State var listOfStuff: [Stuff] = []
    @State private var searchText = ""
    
    var filteredListOfStuff: [Stuff]  {
        if(searchText.isEmpty) {
            return listOfStuff
        } else {
         return listOfStuff.filter({$0.name.localizedStandardContains(searchText)})
        }
    }

    
    var body: some View {
        NavigationStack {
            VStack {
                
                List(filteredListOfStuff, id: \.id) { each in
                    NavigationLink {
                        VStack {
                            Text(each.name)
                                .font(.title3)
                            Text(each.des)
                                .font(.callout)
                        }
                    } label: {
                        Text(each.name)
                          
                    }
                    .listRowBackground(Color.customGreen)
                    
                }
                .searchable(text: $searchText)
                .scrollContentBackground(.hidden)
                .background(.customPurple)
                Spacer()
                HStack {
                    Button(action: {
                        showSheet = true
                    }) {
                        VStack {
                            Image(systemName: "plus")
                                .bold()
                                .shadow(radius: 1)
                                .foregroundColor(.white)
                        }
                        .frame(width: 50,height: 50)
                        .background(.customGreen)
                        .cornerRadius(10)
                        .shadow(radius: 10, y: 10)
                    }
                    
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
            .padding()
            .background(.customPurple)
            .sheet(isPresented: $showSheet) {
                VStack(alignment: .leading, spacing: 10){
                    Text("Stuff Name")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                    TextField("", text: $nameOfTheStuff)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(8)
                        .overlay(
                            Capsule()
                                .stroke(Color.gray, lineWidth: 1)
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                        )
                        .frame(maxWidth: 350)

                    
                    Text("Description")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                    TextEditor(text: $description)
                        .padding()
                        .background(Color.white)
                        .overlay(
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(Color.gray, lineWidth: 1)
                                .shadow(color: Color.black.opacity(0.2), radius: 4, x: 0, y: 2)
                        )
                        .frame(maxWidth: 350, minHeight: 100)

                    
                    Spacer()
                    Button {
                        
                        validateForm()
                        
                        if(isFormValid) {
                            addNewStuff()
                        }
                        
                        resetState()
                        
                    } label: {
                        Text("Save")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.customPurple)
                            .foregroundStyle(.white)
                            .cornerRadius(30)
                    }
                    
                }
                .padding()
                .padding(.top, 20)
                .presentationDetents([.medium, .large])
            }
            .alert("Alert⚠️", isPresented: $showAlert) {
                Text(errMsg)
                Button("Ok") {
                    errMsg = ""
                    showAlert = false
                }
            }
        }
    }
    
    func resetState() {
        nameOfTheStuff = ""
        description = ""
        showSheet = false
    }
    
    func addNewStuff() {
        listOfStuff.append(Stuff(name: nameOfTheStuff, des: description))
    }
    
    func validateForm() {
        if(nameOfTheStuff == "") {
            errMsg = Constants.nameError
            showAlert = true
            isFormValid = false
            return
        }
        
        if(description == "") {
            errMsg = Constants.descriptionError
            showAlert = true
            isFormValid = false
            return
            
        }
        
        isFormValid = true
    }
}

#Preview {
    ContentView()
}
