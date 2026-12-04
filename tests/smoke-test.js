const test=require('node:test');const assert=require('node:assert/strict');
test('API smoke test: server health',async()=>{const r=await fetch('http://localhost:3000/api/health');assert.equal(r.status,200);const j=await r.json();assert.equal(j.success,true);assert.equal(j.data.status,'running')});
