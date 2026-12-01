class_name NetworkManager
extends Node

const PORT = 4242
const DEFAULT_IP = "127.0.0.1"

signal connection_successful
signal connection_failed

func host_game() -> bool:
	var peer = ENetMultiplayerPeer.new()
	var error = peer.create_server(PORT, 2)
	if error != OK:
		print("Не удалось создать LAN сервер:", error)
		return false
		
	multiplayer.multiplayer_peer = peer
	print("LAN Сервер успешно запущен. Ожидаем второго игрока...")
	return true

func join_game(ip_address: String = DEFAULT_IP) -> bool:
	if ip_address.is_empty():
		ip_address = DEFAULT_IP
		
	var peer = ENetMultiplayerPeer.new()
	var error = peer.create_client(ip_address, PORT)
	if error != OK:
		print("Не удалось подключиться к серверу:", ip_address)
		return false

	multiplayer.multiplayer_peer = peer
	
	multiplayer.connected_to_server.connect(func(): connection_successful.emit())
	multiplayer.connection_failed.connect(func(): connection_failed.emit())
	return true
