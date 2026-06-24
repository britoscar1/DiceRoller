import SwiftUI

struct DiceView: View {
    @StateObject var viewModel: DiceViewModel = DiceViewModel()

    var body: some View {
        VStack(spacing: 24) {
            Text("Dice Roller")
                .font(.title)

            Text("Shake to roll the dice")
                .font(.headline)
                .foregroundStyle(.secondary)

            Text("\(viewModel.diceResult)")
                .font(.system(size: 90, weight: .bold))
                .frame(width: 150, height: 150)
                .background(.thinMaterial)
                .clipShape(RoundedRectangle(cornerRadius: 18))

            VStack(spacing: 6) {
                Text(viewModel.statusText)
                    .font(.headline)
                Text("Motion: \(viewModel.accelerationText)")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            if viewModel.errorMessage.isEmpty == false {
                Text(viewModel.errorMessage)
                    .multilineTextAlignment(.center)
                    .foregroundStyle(.red)
            }

            HStack(spacing: 12) {
                Button("Start") {
                    viewModel.start()
                }
                .frame(maxWidth: .infinity)
                .buttonStyle(.borderedProminent)

                Button("Stop") {
                    viewModel.stop()
                }
                .frame(maxWidth: .infinity)
                .buttonStyle(.borderedProminent)
            }

            HStack(spacing: 12) {
                Button("Demo Roll") {
                    viewModel.demoRoll()
                }
                .frame(maxWidth: .infinity)
                .buttonStyle(.bordered)

                Button("Reset") {
                    viewModel.reset()
                }
                .frame(maxWidth: .infinity)
                .buttonStyle(.bordered)
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("History")
                    .font(.headline)

                if viewModel.history.isEmpty {
                    Text("No rolls yet")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(viewModel.history) { item in
                        HStack {
                            Text("Rolled \(item.value)")
                            Spacer()
                            Text(item.createdAt, style: .time)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Spacer()
        }
        .padding()
        .onDisappear {
            viewModel.stop()
        }
    }
}

#Preview {
    DiceView()
}
