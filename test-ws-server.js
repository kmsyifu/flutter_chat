const WebSocket = require('ws');

// Create WebSocket server on port 3000
const wss = new WebSocket.Server({
    port: 3000,
    cors: {
        origin: '*',
        credentials: false
    }
});

console.log('Test WebSocket server starting on port 3000...');

wss.on('connection', (ws, req) => {
    console.log('New client connected from:', req.connection.remoteAddress);

    // Send welcome message
    ws.send(JSON.stringify({
        type: 'system',
        message: 'Connected to test WebSocket server',
        timestamp: new Date().toISOString()
    }));

    // Handle incoming messages
    ws.on('message', (data) => {
        try {
            const message = JSON.parse(data);
            console.log('Received:', message);

            // Echo back the message
            ws.send(JSON.stringify({
                type: 'echo',
                original: message,
                timestamp: new Date().toISOString()
            }));
        } catch (error) {
            console.error('Error parsing message:', error);
            ws.send(JSON.stringify({
                type: 'error',
                message: 'Invalid message format',
                timestamp: new Date().toISOString()
            }));
        }
    });

    // Handle client disconnect
    ws.on('close', () => {
        console.log('Client disconnected');
    });

    // Handle errors
    ws.on('error', (error) => {
        console.error('WebSocket error:', error);
    });
});

// Handle server shutdown gracefully
process.on('SIGINT', () => {
    console.log('\nShutting down test WebSocket server...');
    wss.close(() => {
        console.log('Test WebSocket server closed');
        process.exit(0);
    });
});

console.log('Test WebSocket server is running on ws://localhost:3000');
console.log('Press Ctrl+C to stop the server');