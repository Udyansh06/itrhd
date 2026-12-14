#!/usr/bin/env python3
"""Local preview: resolves <!-- #include file="x" --> and strips <% ... %> so
.asp pages render as plain HTML. No database, so the visitor count shows as —.
Run from the site folder:  python3 serve.py   ->  http://localhost:8080"""
import http.server, socketserver, os, re, mimetypes

INC = re.compile(r'<!--\s*#include\s+file="([^"]+)"\s*-->', re.I)
def render(path, depth=0):
    raw = open(path, 'rb').read().decode('utf-8', 'replace')
    if depth < 5:
        raw = INC.sub(lambda m: render(os.path.join(os.path.dirname(path), m.group(1)), depth+1)
                      if os.path.exists(os.path.join(os.path.dirname(path), m.group(1))) else '', raw)
    raw = re.sub(r'<%=\s*counterVal\s*%>', '—', raw)
    return re.sub(r'<%.*?%>', '', raw, flags=re.S)

class H(http.server.SimpleHTTPRequestHandler):
    def do_GET(self):
        p = self.path.split('?')[0]
        if p in ('/', ''): p = '/index.asp'
        fs = os.path.join(os.getcwd(), p.lstrip('/').replace('%20', ' '))
        if p.lower().endswith(('.asp', '.html')) and os.path.isfile(fs):
            body = render(fs).encode('utf-8')
            self.send_response(200)
            self.send_header('Content-Type', 'text/html; charset=utf-8')
            self.send_header('Content-Length', str(len(body)))
            self.end_headers(); self.wfile.write(body); return
        super().do_GET()
    def log_message(self, *a): pass

socketserver.ThreadingTCPServer.allow_reuse_address = True
print('http://localhost:8080')
socketserver.ThreadingTCPServer(('', 8080), H).serve_forever()
