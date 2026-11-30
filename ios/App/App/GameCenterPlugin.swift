//
//  GameCenterPlugin.swift
//  App
//
//  Created by Raul Recalde on 11/28/26.
//


import Foundation
import Capacitor
import GameKit

@objc(GameCenterPlugin)
public class GameCenterPlugin: CAPPlugin, CAPBridgedPlugin {
    public let identifier = "GameCenterPlugin"
    public let jsName = "GameCenter"
    public let pluginMethods: [CAPPluginMethod] = [
        CAPPluginMethod(name: "authenticate", returnType: CAPPluginReturnPromise)
    ]

    @objc func authenticate(_ call: CAPPluginCall) {
        DispatchQueue.main.async {
            let player = GKLocalPlayer.local
            if player.isAuthenticated {
                call.resolve([
                    "playerID": player.gamePlayerID,
                    "displayName": player.displayName,
                    "alias": player.alias
                ])
                return
            }

            player.authenticateHandler = { viewController, error in
                if let vc = viewController {
                    self.bridge?.viewController?.present(vc, animated: true)
                    return
                }
                if let err = error {
                    call.reject(err.localizedDescription)
                    return
                }
                if player.isAuthenticated {
                    call.resolve([
                        "playerID": player.gamePlayerID,
                        "displayName": player.displayName,
                        "alias": player.alias
                    ])
                } else {
                    call.reject("Game Center authentication cancelled.")
                }
            }
        }
    }
}