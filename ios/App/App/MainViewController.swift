import UIKit
import WebKit
import GameKit
import Capacitor

class MainViewController: CAPBridgeViewController, WKScriptMessageHandler {

    override open func capacitorDidLoad() {
        super.capacitorDidLoad()
        bridge?.registerPluginInstance(GameCenterPlugin())
        bridge?.webView?.configuration.userContentController.add(self, name: "gameCenter")
    }

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        guard message.name == "gameCenter" else { return }

        DispatchQueue.main.async {
            let player = GKLocalPlayer.local
            if player.isAuthenticated {
                self.sendGameCenterResult(
                    playerID: player.gamePlayerID,
                    displayName: player.displayName,
                    alias: player.alias,
                    error: nil
                )
                return
            }

            player.authenticateHandler = { viewController, error in
                if let vc = viewController {
                    self.present(vc, animated: true)
                    return
                }
                if let err = error {
                    self.sendGameCenterResult(playerID: nil, displayName: nil, alias: nil, error: err.localizedDescription)
                    return
                }
                if player.isAuthenticated {
                    self.sendGameCenterResult(
                        playerID: player.gamePlayerID,
                        displayName: player.displayName,
                        alias: player.alias,
                        error: nil
                    )
                } else {
                    self.sendGameCenterResult(playerID: nil, displayName: nil, alias: nil, error: "Game Center sign-in was cancelled.")
                }
            }
        }
    }

    private func sendGameCenterResult(playerID: String?, displayName: String?, alias: String?, error: String?) {
        var payload: [String: Any] = [:]
        if let playerID = playerID { payload["playerID"] = playerID }
        if let displayName = displayName { payload["displayName"] = displayName }
        if let alias = alias { payload["alias"] = alias }
        if let error = error { payload["error"] = error }

        guard let data = try? JSONSerialization.data(withJSONObject: payload),
              let json = String(data: data, encoding: .utf8) else { return }

        let js = "window.__onNativeGameCenterAuth && window.__onNativeGameCenterAuth(\(json));"
        bridge?.webView?.evaluateJavaScript(js, completionHandler: nil)
    }
}
