//
//  Client.swift
//  MTSI
//
//  Created by Frank Yang on 7/20/24.
//

import Foundation
import Starscream

protocol WebSocketManagerDelegate: AnyObject {
    func didReceiveMessage(_ message: String)
    func didReceiveError(_ error: Error?)
    func didConnect()
    func didDisconnect(with reason: String, code: UInt16)
}

class WebSocketManager: WebSocketDelegate {
    weak var delegate: WebSocketManagerDelegate?
    private var socket: WebSocket?

    @Published var isConnected: Bool = false
    
    init(url: String) {
        if let url = URL(string: url) {
            let request = URLRequest(url: url)
            self.socket = WebSocket(request: request)
            self.socket?.delegate = self
        } else {
            print("Invalid URL")
        }
    }

    func connect() {
//        if (self.isConnected) {
//            print("WebSocket is already connected")
//            return
//        }
        socket?.connect()
        self.isConnected = true
    }

    func disconnect() {
//        if (!self.isConnected) {
//            print("WebSocket is already disconnected")
//            return
//        }
        socket?.disconnect()
        self.isConnected = false
    }

    func sendSignal(_ signal: String) {
        print("Continuing sending signal...")
        print("Sending signal -> \(signal)")
        socket?.write(string: signal) {
            print("Signal sent -> \(signal))")
        }
    }

    // WebSocketDelegate methods
    func didReceive(event: Starscream.WebSocketEvent, client: any Starscream.WebSocketClient) {
        switch event {
        case .connected(let headers):
            print("WebSocket is connected: \(headers)")
            delegate?.didConnect()
            self.isConnected = true
        case .disconnected(let reason, let code):
            print("WebSocket is disconnected: \(reason) with code: \(code)")
            delegate?.didDisconnect(with: reason, code: code)
            self.isConnected = false
        case .text(let string):
            print("Received text: \(string)")
            delegate?.didReceiveMessage(string)
        case .binary(let data):
            print("Received data: \(data.count)")
        case .ping(let pingData):
//            print("Received ping: \(pingData?.count ?? 0) bytes")
            print("", terminator: "")
        case .pong(let pongData):
            print("Received pong: \(pongData?.count ?? 0) bytes")
        case .viabilityChanged(let isViable):
            print("Connection viability changed: \(isViable)")
        case .reconnectSuggested(let isReconnectSuggested):
            print("Reconnect suggested: \(isReconnectSuggested)")
        case .cancelled:
            print("WebSocket was cancelled")
            self.isConnected = false
        case .error(let error):
            handleError(error)
            self.isConnected = false
        case .peerClosed:
            print("Peer closed connection.")
            self.isConnected = false
        }
    }

    private func handleError(_ error: Error?) {
        if let e = error as? WSError {
            print("WebSocket encountered an error: \(e.message)")
            delegate?.didReceiveError(e)
        } else if let e = error {
            print("WebSocket encountered an error: \(e.localizedDescription)")
            delegate?.didReceiveError(e)
        } else {
            print("WebSocket encountered an unknown error")
            delegate?.didReceiveError(nil)
        }
    }
}

