//
//  MainViewController.swift
//  App
//
//  Created by Raul Recalde on 11/28/26.
//


import UIKit
import Capacitor

class MainViewController: CAPBridgeViewController {
    override open func capacitorDidLoad() {
        bridge?.registerPluginInstance(GameCenterPlugin())
    }
}