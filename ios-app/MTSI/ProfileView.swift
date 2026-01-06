import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var stuffedAnimal: StuffedAnimal
    @State private var childName: String = ""
    @State private var childAge: String = ""
    @State private var childDescription: String = ""
    @State private var isEditing: Bool = false

    var body: some View {
        NavigationView {
            ZStack { // Use ZStack to layer the background
                Color(UIColor(red: 0.9, green: 0.8, blue: 0.7, alpha: 1.0)) // Light brown background
                    .edgesIgnoringSafeArea(.all) // Extend the color to the edges of the screen
                
                VStack {
                    HStack {
                        Text("Profile")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(.leading)
                            .foregroundColor(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0)))
                        Spacer()
                    }

                    VStack(alignment: .center, spacing: 20) {
                        // Profile Picture
                        Image("Child")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 175, height: 175)
//                            .padding()
                            .background(Color.gray.opacity(0.2))
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0)), lineWidth: 5))
                        
                        VStack(alignment: .leading, spacing: 15) {
                            HStack {
                                Text("Name: ")
                                    .font(.headline)
                                    .padding(.leading, 5)
                                    .foregroundColor(.black)
                                if isEditing {
                                    TextField("Enter name", text: $childName)
                                        .textFieldStyle(RoundedBorderTextFieldStyle())
                                        .padding([.horizontal, .vertical], 10)
                                        .cornerRadius(8)
                                } else {
                                    Text(childName)
                                        .font(.body)
                                        .padding([.horizontal, .vertical], 10)
                                        .cornerRadius(8)
                                        .foregroundColor(.black)
                                }
                            }
                            .padding(.top)
                            
                            HStack {
                                Text("Age: ")
                                    .font(.headline)
                                    .padding(.leading, 5)
                                    .foregroundColor(.black)
                                if isEditing {
                                    TextField("Enter age", text: $childAge)
                                        .textFieldStyle(RoundedBorderTextFieldStyle())
                                        .padding([.horizontal, .vertical], 10)
                                        .cornerRadius(8)
                                        .keyboardType(.numberPad)
                                } else {
                                    Text(childAge)
                                        .font(.body)
                                        .padding([.horizontal, .vertical], 10)
                                        .cornerRadius(8)
                                        .foregroundColor(.black)
                                }
                            }
                            
                            VStack(alignment: .leading) {
                                Text("Description: ")
                                    .font(.headline)
                                    .padding(.leading, 5)
                                    .foregroundColor(.black)
                                if isEditing {
                                    TextField("Enter description", text: $childDescription)
                                        .textFieldStyle(RoundedBorderTextFieldStyle())
                                        .padding([.horizontal, .vertical], 10)
                                        .cornerRadius(8)
                                        .padding(.bottom)
                                } else {
                                    Text(childDescription)
                                        .font(.body)
                                        .padding([.horizontal, .vertical], 10)
                                        .cornerRadius(8)
                                        .multilineTextAlignment(.leading)
                                        .padding(.bottom)
                                        .foregroundColor(.black)
                                }
                            }
                            .padding(.top, 5)
                        }
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(15)
                        .padding(.horizontal, 20)

                        HStack {
                            if isEditing {
                                Button(action: {
                                    // Save changes
                                    stuffedAnimal.CHILD_NAME = childName
                                    stuffedAnimal.CHILD_AGE = Int(childAge) ?? stuffedAnimal.CHILD_AGE
                                    stuffedAnimal.CHILD_DESC = childDescription
                                    isEditing = false
                                }) {
                                    Text("Save")
                                        .foregroundColor(.white)
                                        .padding()
                                        .background(Color.green)
                                        .cornerRadius(10)
                                        .shadow(radius: 5)
                                }
                            } else {
                                Button(action: {
                                    // Enable editing
                                    childName = stuffedAnimal.CHILD_NAME
                                    childAge = String(stuffedAnimal.CHILD_AGE)
                                    childDescription = stuffedAnimal.CHILD_DESC ?? ""
                                    isEditing = true
                                }) {
                                    Text("Edit")
                                        .foregroundColor(.white)
                                        .padding()
//                                        .background(Color.blue)
                                        .background(Color(UIColor(red: 0.5, green: 0.25, blue: 0.15, alpha: 1.0)))
                                        .cornerRadius(10)
                                        .shadow(radius: 5)
                                }
                            }
                        }
                        .padding(.top, 20)
                    }
                    .padding(.vertical)

                    Spacer()

                    Text("Stars Collected: \(stuffedAnimal.STARS)")
                        .font(.title)
                        .padding(.bottom, 20)
                        .foregroundColor(.black)
                }
                .padding()
                .onAppear {
                    // Load initial data
                    childName = stuffedAnimal.CHILD_NAME
                    childAge = String(stuffedAnimal.CHILD_AGE)
                    childDescription = stuffedAnimal.CHILD_DESC ?? ""
                }
            }
        }
    }
}

struct ProfileView_Previews: PreviewProvider {
    static var previews: some View {
        ProfileView()
            .environmentObject(StuffedAnimal())
    }
}
