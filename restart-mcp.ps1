#!/usr/bin/env powershell
# MCP SQLite Memory Bank Restart Script

Write-Host "🔄 Restarting MCP SQLite Memory Bank Server..." -ForegroundColor Yellow

# Force refresh the uvx cache for latest version
# (the server has no --help; it speaks JSON-RPC on stdin/stdout, so send an
# initialize handshake and let EOF end the process)
Write-Host "📦 Refreshing package cache..." -ForegroundColor Cyan
'{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"probe","version":"0"}}}' | uvx --refresh mcp-sqlite-memory-bank 2>$null | Out-Null

# Test if the server starts correctly
Write-Host "🧪 Testing server startup..." -ForegroundColor Cyan
$test = Start-Process -FilePath "uvx" -ArgumentList "mcp-sqlite-memory-bank" -PassThru -WindowStyle Hidden
Start-Sleep -Seconds 2
if (!$test.HasExited) {
    $test.Kill()
    Write-Host "✅ Server test successful!" -ForegroundColor Green
} else {
    Write-Host "❌ Server test failed!" -ForegroundColor Red
    exit 1
}

Write-Host "🎉 MCP SQLite Memory Bank is ready!" -ForegroundColor Green
Write-Host "📝 To restart in VS Code: Ctrl+Shift+P → 'MCP: Restart Server'" -ForegroundColor Blue
