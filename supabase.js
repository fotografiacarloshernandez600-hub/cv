// ─────────────────────────────────────────────────────────
//  supabase.js  —  Cliente Supabase (fetch nativo, sin SDK)
// ─────────────────────────────────────────────────────────

const SUPABASE_URL      = 'https://gfpdzmnmxrjsntfoajpj.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_NguWReme-KlNINg7tfJsVw_JI5jFqya';

const db = {
  async get(table) {
    const res = await fetch(`${SUPABASE_URL}/rest/v1/${table}?select=*`, {
      headers: {
        'apikey': SUPABASE_ANON_KEY,
        'Authorization': `Bearer ${SUPABASE_ANON_KEY}`,
      }
    });
    if (!res.ok) throw new Error(`GET ${table} → ${res.status} ${await res.text()}`);
    return res.json();
  },

  async upsert(table, data) {
    const res = await fetch(`${SUPABASE_URL}/rest/v1/${table}`, {
      method: 'POST',
      headers: {
        'apikey': SUPABASE_ANON_KEY,
        'Authorization': `Bearer ${SUPABASE_ANON_KEY}`,
        'Content-Type': 'application/json',
        'Prefer': 'resolution=merge-duplicates,return=representation',
      },
      body: JSON.stringify(data)
    });
    if (!res.ok) throw new Error(`UPSERT ${table} → ${res.status} ${await res.text()}`);
    return res.json();
  },

  async del(table, id) {
    const res = await fetch(`${SUPABASE_URL}/rest/v1/${table}?id=eq.${id}`, {
      method: 'DELETE',
      headers: {
        'apikey': SUPABASE_ANON_KEY,
        'Authorization': `Bearer ${SUPABASE_ANON_KEY}`,
        'Prefer': 'return=representation',
      }
    });
    if (!res.ok) throw new Error(`DELETE ${table}[${id}] → ${res.status} ${await res.text()}`);
    return res.json();
  }
};
