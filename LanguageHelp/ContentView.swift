import SwiftUI

enum Language: String, CaseIterable, Identifiable {
    case hindi = "hi"
    case telugu = "te"
    case spanish = "es"
    case japanese = "ja"

    var id: String { rawValue }

    var name: String {
        switch self {
        case .hindi: "Hindi"
        case .telugu: "Telugu"
        case .spanish: "Spanish"
        case .japanese: "Japanese"
        }
    }
}

struct ContentView: View {
    @State private var selectedLanguage: Language = .hindi

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Text("Select a language")
                    .font(.largeTitle.weight(.semibold))

                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(Language.allCases) { lang in
                        Button {
                            selectedLanguage = lang
                        } label: {
                            Text(lang.name)
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(
                                    RoundedRectangle(cornerRadius: 12)
                                        .fill(selectedLanguage == lang
                                              ? Color.accentColor.opacity(0.2)
                                              : Color.secondary.opacity(0.1))
                                )
                        }
                        .buttonStyle(.plain)
                    }
                }

                NavigationLink {
                    ContextView(language: selectedLanguage)
                } label: {
                    Text("Continue with \(selectedLanguage.name)")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)

                Spacer()
            }
            .padding()
            .navigationTitle("Languages")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct ContextView: View {
    let language: Language

    var body: some View {
        VStack(spacing: 12) {
            Text("Hello, World!")
            Text("You selected: \(language.name) [\(language.rawValue)]")
                .foregroundStyle(.secondary)
        }
        .navigationTitle("Context")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ContentView()
}
