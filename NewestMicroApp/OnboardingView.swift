import SwiftUI

struct OnboardingView: View {
    private let goals = [
        "Build a daily learning habit",
        "Improve productivity skills",
        "Learn quick tech concepts"
    ]

    @State private var draftName: String
    @State private var draftGoal: String

    let onContinue: (String, String) -> Void

    init(userName: String, selectedGoal: String, onContinue: @escaping (String, String) -> Void) {
        _draftName = State(initialValue: userName)
        _draftGoal = State(initialValue: selectedGoal)
        self.onContinue = onContinue
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Welcome to MicroSkill")
                            .font(.system(size: 32, weight: .bold, design: .rounded))

                        Text("Set up your learning space in under a minute. We’ll use this to personalize the next steps.")
                            .font(.body)
                            .foregroundStyle(.secondary)
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your name")
                            .font(.headline)

                        TextField("Enter your name", text: $draftName)
                            .textInputAutocapitalization(.words)
                            .padding()
                            .background(
                                RoundedRectangle(cornerRadius: 16)
                                    .fill(Color(.secondarySystemBackground))
                            )
                    }

                    VStack(alignment: .leading, spacing: 12) {
                        Text("Choose your main goal")
                            .font(.headline)

                        ForEach(goals, id: \.self) { goal in
                            Button {
                                draftGoal = goal
                            } label: {
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(goal)
                                            .font(.body.weight(.semibold))
                                        Text(goalSubtitle(for: goal))
                                            .font(.footnote)
                                            .foregroundStyle(.secondary)
                                    }

                                    Spacer()

                                    Image(systemName: draftGoal == goal ? "checkmark.circle.fill" : "circle")
                                        .font(.title3)
                                        .foregroundStyle(draftGoal == goal ? Color.accentColor : .secondary)
                                }
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 18)
                                        .stroke(draftGoal == goal ? Color.accentColor : Color.gray.opacity(0.25), lineWidth: 1.5)
                                )
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(goal)
                        }
                    }

                    Button {
                        onContinue(draftName, resolvedGoal)
                    } label: {
                        Text("Continue")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(resolvedGoal.isEmpty ? Color.gray.opacity(0.3) : Color.accentColor)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                    .disabled(resolvedGoal.isEmpty)
                }
                .padding(24)
            }
            .background(Color(.systemBackground))
        }
    }

    private var resolvedGoal: String {
        draftGoal.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private func goalSubtitle(for goal: String) -> String {
        switch goal {
        case "Build a daily learning habit":
            return "Short lessons designed to help you stay consistent."
        case "Improve productivity skills":
            return "Focus on practical techniques you can apply each day."
        case "Learn quick tech concepts":
            return "Pick up bite-sized concepts without long study sessions."
        default:
            return ""
        }
    }
}
