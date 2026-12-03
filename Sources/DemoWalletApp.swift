import SwiftUI

@main
struct DemoWalletApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @AppStorage("demoBalance")
    private var balance = "0.00"

    var body: some View {
        VStack(spacing: 25) {
            Text("Demo Wallet")
                .font(.largeTitle)
                .bold()

            Text("DEMO — 模拟资金")
                .foregroundColor(.orange)
                .bold()

            Text("$" + balance)
                .font(.system(size: 44))
                .bold()

            TextField("修改模拟余额", text: $balance)
                .keyboardType(.decimalPad)
                .textFieldStyle(.roundedBorder)

            Text("仅供演示，不代表真实资产")
                .foregroundColor(.secondary)

            Spacer()
        }
        .padding(30)
    }
}
