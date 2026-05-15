import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var showTutorial = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Spacer()
                    .frame(height: 10)
                
                Text("SENET GAME")
                    .fontWeight(.bold)
                    .font(.system(size: 60))
                    .fontDesign(Font.Design.rounded)
                    .padding()
                
                NavigationLink(destination: GameMenuView()) {
                    HStack(spacing: 10) {
                        Image(systemName: "gamecontroller.fill")
                            .font(.system(size: 30))
                            .foregroundStyle(.black)
                        Text("Play")
                            .foregroundStyle(.black)
                            .fontWeight(.bold)
                            .font(.system(size: 32))
                    }
                    .frame(width: 320, height: 55)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 0.76, green: 0.67, blue: 0.5))
                
                NavigationLink(destination: SettingsView()) {
                    HStack(spacing: 10) {
                        Image(systemName: "gearshape.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(.black)
                        Text("Settings")
                            .foregroundStyle(.black)
                            .fontWeight(.bold)
                            .font(.system(size: 32))
                    }
                    .frame(width: 320, height: 55)
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 0.76, green: 0.67, blue: 0.5))
                
                
                Button(action: { showTutorial = true }) {
                    Text("Tutorial")
                        .foregroundStyle(.black)
                        .fontWeight(.bold)
                        .frame(width: 320, height: 55)
                        .font(.system(size: 32))
                }
                .buttonStyle(.borderedProminent)
                .tint(Color(red: 0.76, green: 0.67, blue: 0.5))
            }
            .fullScreenCover(isPresented: $showTutorial) {
                TutorialView()
            }
        }
    }
}



struct TutorialView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var currentPage = 0
    
    private let pages: [(title: String, body: String)] = [
        ("Basic Rules of Senet",
         "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. "),
        ("Movement",
         "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. "),
        ("Goal of the Game",
         "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. ")
    ]
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            Color(red: 0.95, green: 0.9, blue: 0.8)
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                HStack(spacing: 10) {
                    
                    if currentPage > 0 {
                        Button(action: { currentPage -= 1 }) {
                            Image(systemName: "arrow.left")
                                .font(.system(size: 30))
                                .fontWeight(.bold)
                                .foregroundStyle(.black)
                                .frame(width: 50, height: 50)
                                .background(
                                    Circle().fill(Color(red: 0.76, green: 0.67, blue: 0.5))
                                )
                        }
                    } else {
                        Color.clear.frame(width: 50, height: 50)
                    }
                    
                    VStack(spacing: 10) {
                        Text(pages[currentPage].title)
                            .foregroundStyle(.black)
                            .fontWeight(.bold)
                            .frame(width: 320, height: 55)
                            .font(.system(size: 32))
                        Text(pages[currentPage].body)
                            .font(.system(size: 20))
                            .padding()
                    }
                    
                    Image(systemName: "photo.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                        .foregroundStyle(.gray)
                        .padding()
                    
                    
                    if currentPage < pages.count - 1 {
                        Button(action: { currentPage += 1 }) {
                            Image(systemName: "arrow.right")
                                .font(.system(size: 30))
                                .fontWeight(.bold)
                                .foregroundStyle(.black)
                                .frame(width: 50, height: 50)
                                .background(
                                    Circle().fill(Color(red: 0.76, green: 0.67, blue: 0.5))
                                )
                        }
                    } else {
                        Color.clear.frame(width: 50, height: 50)
                    }
                }
                .background(Color.black.opacity(0.1))
                .frame(width: 780, height: 250)
                .cornerRadius(40)
                
                Spacer()
            }
            
           
            Button(action: { dismiss() }) {
                Image(systemName: "xmark")
                    .font(.system(size: 26))
                    .fontWeight(.bold)
                    .foregroundStyle(.black)
                    .frame(width: 50, height: 50)
                    .background(
                        Circle().fill(Color(red: 0.76, green: 0.67, blue: 0.5))
                    )
            }
            .padding(30)
        }
    }
}


enum BoardTheme: Int, CaseIterable {
    case classic
    case dark
    case neon

    var boardColor: Color {
        switch self {
        case .classic: return Color(red: 0.88, green: 0.78, blue: 0.58) // parchment wood
        case .dark:    return Color(red: 0.15, green: 0.10, blue: 0.05) // deep wood
        case .neon:    return Color(red: 0.05, green: 0.05, blue: 0.12) // dark base
        }
    }

    var coneColor: Color {
        switch self {
        case .classic: return Color(red: 0.20, green: 0.15, blue: 0.10)
        case .dark:    return Color(red: 0.80, green: 0.75, blue: 0.65)
        case .neon:    return Color(red: 0.0,  green: 0.9,  blue: 1.0)
        }
    }

    var circColor: Color {
        switch self {
        case .classic: return Color(red: 0.95, green: 0.92, blue: 0.85)
        case .dark:    return Color(red: 0.70, green: 0.65, blue: 0.55)
        case .neon:    return Color(red: 1.0,  green: 0.2,  blue: 0.9)
        }
    }

    var title: String {
        switch self {
        case .classic: return "Classic"
        case .dark:    return "Dark"
        case .neon:    return "Neon"
        }
    }
}

@Model
final class SettingsData {
    var selectedThemeRaw: Int
    var soundOn: Bool

    init(selectedThemeRaw: Int = 0, soundOn: Bool = true) {
        self.selectedThemeRaw = selectedThemeRaw
        self.soundOn = soundOn
    }

    var selectedTheme: BoardTheme {
        get { BoardTheme(rawValue: selectedThemeRaw) ?? .classic }
        set { selectedThemeRaw = newValue.rawValue }
    }
}



struct SettingsView: View {
    @State private var soundOn: Bool = true
    @State private var selectedTheme: BoardTheme = .classic

    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()

            VStack(spacing: 25) {

                Text("Settings")
                    .font(.system(size: 50, weight: .bold))
                    .foregroundStyle(.black)

                // Sound Toggle
                HStack(spacing: 12) {
                    Image(systemName: soundOn ? "speaker.wave.2.fill" : "speaker.slash.fill")
                        .font(.system(size: 28))
                        .foregroundStyle(.black)

                    Toggle("Sound", isOn: $soundOn)
                        .labelsHidden()
                        .tint(Color(red: 0.76, green: 0.67, blue: 0.5))
                }

                // Theme buttons
                Text("Board Themes")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.black)

                HStack(spacing: 20) {
                    ForEach(BoardTheme.allCases, id: \.self) { theme in
                        Button {
                            selectedTheme = theme
                        } label: {
                            VStack(spacing: 8) {
                                Rectangle()
                                    .fill(theme.boardColor)
                                    .frame(width: 70, height: 70)
                                    .cornerRadius(10)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 10)
                                            .stroke(selectedTheme == theme ? Color.black : Color.clear, lineWidth: 3)
                                    )

                                Text(theme.title)
                                    .font(.caption)
                                    .foregroundStyle(.black)
                            }
                        }
                    }
                }

                Spacer()
            }
            .padding()
        }
    }
}

struct GameMenuView: View {
    var body: some View {
        VStack(spacing: 20) {
            Spacer()
                .frame(height: 10)
            
            Text("GAME MODE")
                .fontWeight(.bold)
                .font(.system(size: 60))
                .fontDesign(Font.Design.rounded)
                .padding()
            
            NavigationLink(destination: SinglePlayerGameView()) {
                HStack(spacing: 10) {
                    Image(systemName: "person.fill")
                        .font(.system(size: 30))
                        .foregroundStyle(.black)
                    Text("Singleplayer")
                        .foregroundStyle(.black)
                        .fontWeight(.bold)
                        .font(.system(size: 32))
                }
                .frame(width: 320, height: 55)
            }
            .buttonStyle(.borderedProminent)
            .tint(Color(red: 0.76, green: 0.67, blue: 0.5))
            
            // Multiplayer button — intentionally left unwired
            Button(action: {
                // not implemented per requirements
            }) {
                HStack(spacing: 10) {
                    Image(systemName: "person.2.fill")
                        .font(.system(size: 28))
                        .foregroundStyle(.black)
                    Text("Multiplayer")
                        .foregroundStyle(.black)
                        .fontWeight(.bold)
                        .font(.system(size: 32))
                }
                .frame(width: 320, height: 55)
            }
            .buttonStyle(.borderedProminent)
            .tint(Color(red: 0.76, green: 0.67, blue: 0.5))
        }
    }
}

enum PieceType {
    case cone
    case circ
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.closeSubpath()
        return path
    }
}

struct PieceView: View {
    let type: PieceType
    
    var body: some View {
        switch type {
        case .cone:
            Triangle()
                .fill(Color(red: 0.15, green: 0.1, blue: 0.05))
                .overlay(Triangle().stroke(Color.black, lineWidth: 5))
                .frame(width: 40, height: 40)
                .cornerRadius(5)
        case .circ:
            Circle()
                .fill(Color(red: 0.97, green: 0.93, blue: 0.85))
                .overlay(Circle().stroke(Color.black, lineWidth: 5))
                
                .frame(width: 40, height: 40)
        }
    }
}

struct SenetSquare: View {
    let piece: PieceType?
    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(Color(red: 0.88, green: 0.78, blue: 0.58))
                .border(Color(red: 0.45, green: 0.35, blue: 0.2), width: 1.5)
                .cornerRadius(10)
            
            if let piece = piece {
                PieceView(type: piece)
            }
        }
        .frame(width: 60, height: 60)
    }
}

struct SinglePlayerGameView: View {
    
    @State private var difficulty: Double = 1
    @State private var gameStarted = false
    @Environment(\.dismiss) private var dismiss
    @State private var showMenu = false

    @State private var board: [PieceType?] = {
        var b: [PieceType?] = Array(repeating: nil, count: 30)
        for i in 0..<10 {
            b[i] = (i % 2 == 0) ? .cone : .circ
        }
        return b
    }()

    var body: some View {

        ZStack {

            Color(red: 0.95, green: 0.9, blue: 0.8)
                .ignoresSafeArea()

            VStack(spacing: 20) {

              
                if !gameStarted {

                    VStack(spacing: 25) {

                        Text("Select Bot Difficulty")
                            .font(.system(size: 30, weight: .bold))

                        Text("Difficulty: \(Int(difficulty))")
                            .font(.system(size: 20))

                        Slider(value: $difficulty, in: 1...5, step: 1)
                            .padding(.horizontal, 40)

                        Button {
                            gameStarted = true
                        } label: {
                            Text("Start Game")
                                .font(.system(size: 24, weight: .bold))
                                .frame(width: 220, height: 60)
                                .background(Color.brown.opacity(0.6))
                                .foregroundStyle(.black)
                                .cornerRadius(14)
                        }
                        .padding(.top, 10)
                    }
                }

             
                else {

                    Spacer()

                    VStack(spacing: 3) {
                        ForEach(0..<3) { row in
                            HStack(spacing: 3) {
                                ForEach(0..<10) { col in
                                    SenetSquare(piece: board[row * 10 + col])
                                }
                            }
                        }
                    }
                    .padding(8)
                    .background(
                        ZStack {
                            
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color(red: 0.35, green: 0.25, blue: 0.12))
                                .offset(y: 16) //

                            
                            RoundedRectangle(cornerRadius: 16)
                                .fill(
                                    LinearGradient(
                                        colors: [
                                            Color(red: 0.68, green: 0.52, blue: 0.30),
                                            Color(red: 0.52, green: 0.38, blue: 0.22)
                                        ],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.black.opacity(0.3), lineWidth: 1)
                                )
                        }
                    )
                  

                    Spacer()
                }

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            VStack {
                HStack {
                    Spacer()

                    Button {
                        withAnimation {
                            showMenu.toggle()
                        }
                    } label: {
                        Image(systemName: "line.3.horizontal")
                            .font(.system(size: 26, weight: .bold))
                            .foregroundStyle(.black)
                            .padding(12)
                            .background(Color.white.opacity(0.7))
                            .clipShape(Circle())
                    }
                    .padding()
                }

                Spacer()
            }


            if showMenu {

                Color.black.opacity(0.4)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation {
                            showMenu = false
                        }
                    }

                VStack {
                    VStack(spacing: 15) {

                        Button {
                            dismiss()
                        } label: {
                            Text("Abandon game")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundStyle(.black)
                                .frame(width: 220, height: 50)
                                .background(Color.white)
                                .cornerRadius(12)
                        }

                        NavigationLink(destination: SettingsView()) {
                            HStack {
                                Image(systemName: "gearshape.fill")
                                Text("Settings")
                            }
                            .font(.system(size: 22, weight: .bold))
                            .foregroundStyle(.black)
                            .frame(width: 220, height: 50)
                            .background(Color.white)
                            .cornerRadius(12)
                        }
                    }
                    .padding()
                    .background(Color.white.opacity(0.95))
                    .cornerRadius(16)
                    .shadow(radius: 10)
                    .offset(y: showMenu ? 0 : -300)
                    .transition(.move(edge: .top))
                    .animation(.spring(response: 0.35, dampingFraction: 0.85), value: showMenu)

                    Spacer()
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    ContentView()
}
