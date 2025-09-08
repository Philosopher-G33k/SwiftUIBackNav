import SwiftUI

struct SuccessView: View {
    var body: some View {
        VStack {
            // Header/Title Area
            Text("Success")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.top)

            Spacer() // Push content down a bit

            // Checkmark Icon
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(.green)

            // Message Text
            Text("Deposit successful")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.top, 10)

            Text("Please retain the cheque until the funds are available in your account.")
                .font(.body)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center) // Important for wrapping text
                .padding(.horizontal)

            Spacer() // Add some space between message and details

            // Details Section (To & Amount)
            VStack(alignment: .leading) {
                HStack {
                    Text("To:")
                        .font(.headline)
                        .foregroundColor(.gray)
                    Text("BUSINESS CIA")
                        .font(.body)
                        .fontWeight(.bold)
                }

                HStack {
                    Text("Amount:")
                        .font(.headline)
                        .foregroundColor(.gray)
                    Text("0.05 GBP")
                        .font(.body)
                        .fontWeight(.bold)
                }
            }
            .padding(.horizontal)


            Spacer() // Add space before the button

            // Done Button
            Button(action: {
                // Action to perform when "Done" is tapped (e.g., navigate back, dismiss view)
                print("Done button tapped")
            }) {
                Text("Done")
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding()
                    .frame(width: .infinity) // Make it full width
                    .background(Color.red)
                    .cornerRadius(10)
            }
            .padding(.horizontal)

            Spacer() // Push the "Deposit another cheque" row to the bottom

            // Deposit Another Cheque Row
            HStack {
                Text("Deposit another cheque")
                    .font(.body)
                    .foregroundColor(.gray)
                Image(systemName: "photo")  // Use a system image for the icon
                    .foregroundColor(.blue)
            }
            .padding(.horizontal)
            .padding(.bottom) // Add some bottom padding

        }
        .padding() // Overall padding around the content
        .background(Color.white) // Set background to white (or whatever you want)
    }
}

struct SuccessView_Previews: PreviewProvider {
    static var previews: some View {
        SuccessView()
    }
}

