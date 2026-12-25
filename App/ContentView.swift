import SwiftUI

var globalLogHandler: ((String) -> Void)?

struct ContentView: View {
    @State private var logs: [String] = ["Pronto para iniciar."]
    @State private var isRunning = false

    var body: some View {
        VStack(spacing: 20) {
            Text("iOS 27 Jailbreak")
                .font(.largeTitle)
                .bold()
                .padding(.top)

            ScrollView {
                VStack(alignment: .leading, spacing: 6) {
                    ForEach(logs, id: \.self) { log in
                        Text(log)
                            .font(.system(.caption, design: .monospaced))
                            .foregroundColor(.green)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            }
            .background(Color.black)
            .cornerRadius(12)
            .padding(.horizontal)

            Button(action: startJailbreak) {
                Text(isRunning ? "Executando..." : "Jailbreak")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(isRunning ? Color.gray : Color.blue)
                    .cornerRadius(12)
            }
            .disabled(isRunning)
            .padding(.horizontal)
            .padding(.bottom)
        }
        .onAppear {
            setupLogger()
        }
    }

    func setupLogger() {
        globalLogHandler = { message in
            DispatchQueue.main.async {
                self.logs.append(message)
            }
        }
        
        set_log_callback { cString in
            if let cString = cString {
                let swiftString = String(cString: cString)
                globalLogHandler?(swiftString)
            }
        }
    }

    func startJailbreak() {
        isRunning = true
        logs.append("--- Iniciando processo ---")
        
        DispatchQueue.global(qos: .userInitiated).async {
            let result = run_jailbreak()
            
            DispatchQueue.main.async {
                if result == 0 {
                    logs.append("Sucesso! Ambiente montado.")
                } else {
                    logs.append("Falha na execucao (Codigo: \(result)).")
                }
                isRunning = false
            }
        }
    }
}
