import http from 'node:http';

const server = http.createServer((req, res) => {
    // Only accept POST /hooks: everything else is 404 - page not found
    if (req.method !== 'POST' || req.url !== '/hooks'){
        
        res.writeHead(404);
        return res.end();
    }
    let body = '';
    req.on('data', chunk => body += chunk); // The body arives in pieces
    req.on('end', () => {
        const event = JSON.parse(body);
        console.log('Recived: ', event.type, event.data);
        res.writeHead(200);
        res.end('ok');

    });
});

server.listen(3000, () => console.log('Listening on http://localhost:3000'));