from http.server import BaseHTTPRequestHandler, HTTPServer


class HolaHandler(BaseHTTPRequestHandler):
    def do_GET(self) -> None:
        if self.path == "/livez":
            body = b"ok"
        elif self.path == "/hola":
            body = b"chao"
        else:
            body = b"hola ms-hola"
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)


if __name__ == "__main__":
    server = HTTPServer(("0.0.0.0", 8002), HolaHandler)
    print("Servidor ms-hola escuchando en el puerto 8002")
    server.serve_forever()